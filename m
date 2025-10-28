From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 03:46:15 +0000
Message-ID: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #450864 it's now possible to sync the member list from a GitHub team to `lib.teams.*.members` by:
- Ensuring that the team has explicit Nixpkgs access and waiting for the [weekly sync](https://github.com/NixOS/nixpkgs/actions/workflows/team.yml) to run and be merged
- Setting the `github` property in [`team-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix):
  ```nix
  some-team.github = "some-team";
  ```
Ideally we should have:
- GitHub teams[^1] should have an entry in `lib.teams`, which ensures that each team member has a contactable maintainers entry
- `lib.teams` should have a matching GitHub team, so they can be requested for review without needing to look up individual members
- `lib.teams.${name} == @NixOS/${name}` so we don't need to guess
- GitHub teams should have a maintainer, so the members can be self-managed, and people know who to ask

[^1]: Only GitHub teams with explicit Nixpkgs access, see the [synced `github-teams.json`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/github-teams.json)

All of this together allows removing the ability to create teams via `team-list.nix` and using self-serviced GitHub teams as the source of truth, mirrored directly to `lib.teams`. This means `lib.teams` will always match the GitHub teams, which is great for transparency and consistency.

To get to that point, we have some manual work to do though. This issue tracks progress towards that. Below is an automatically generated listing of all the remaining issues[^3]. It was generated with the following script on #456345. If we really want to go for this, we should ping everybody for crowd-sourcing this.

Cc @NixOS/nixpkgs-core
```nix
let
  lib = import ./lib;
  githubTeams = lib.importJSON ./maintainers/github-teams.json;
  expectedPairs = [
    "acme"
    "bazel"
    "coq"
    "dotnet"
    "emacs"
    "gitlab"
    "kodi"
    "lxc"
    "mate"
    { github = "nix-formatting"; libTeam = "formatter"; }
    { github = "nix-team"; libTeam = "nix"; }
    "node"
    "xfce"
  ];

  pairsLibToGh = lib.listToAttrs (lib.map (v: lib.nameValuePair (v.libTeam or v) (v.github or v)) expectedPairs);
  libToGh = lib.mapAttrs (ln: lv: lv.github or pairsLibToGh.${ln} or null) lib.teams;

  ghMap = lib.mapAttrs' (ln: lv: lib.nameValuePair lv.github ln) (lib.filterAttrs (ln: lv: lv ? github) lib.teams);
  pairsGhToLib = lib.listToAttrs (lib.map (v: lib.nameValuePair (v.github or v) (v.libTeam or v)) expectedPairs);
  ghToLib = lib.mapAttrs (ghn: ghv: ghMap.${ghn} or pairsGhToLib.${ghn} or null) githubTeams;

  ghCommon = lib.filterAttrs (ghn: ln: ln != null) ghToLib;

  ghMembers = ghn: lib.map lib.toLower (lib.attrNames (githubTeams.${ghn}.maintainers // githubTeams.${ghn}.members));
  #idToHandle = lib.mapAttrs' (_: v: lib.nameValuePair (toString v.githubId) v.github) lib.maintainers;
  libMembers = ln: lib.map (m: lib.toLower m.github) lib.teams.${ln}.members;

  memberMismatch = lib.filterAttrs (ghn: { ln, onlyGh, onlyLib }: onlyGh != [] || onlyLib != []) (lib.mapAttrs (ghn: ln:
    let
      gh = lib.sort builtins.lessThan (ghMembers ghn);
      l = lib.sort builtins.lessThan (libMembers ln);
    in
    {
      inherit ln;
      onlyGh = lib.subtractLists l gh;
      onlyLib = lib.subtractLists gh l;
    }
  ) ghCommon);

  ghWithoutLib = lib.attrNames (lib.filterAttrs (gn: ln: ln == null) ghToLib);

  nameMismatch = lib.filterAttrs (ghn: ln: ghn != ln) ghCommon;

  maintainerLess = lib.attrNames (lib.filterAttrs (ghn: ghv: ghv.maintainers == {}) githubTeams);

  libWithoutGh = lib.attrNames (lib.filterAttrs (ln: gn: gn == null) libToGh);

  teamsWithPos = import ./maintainers/team-list.nix { inherit lib; };
  libPos = ln: "https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L${toString (builtins.unsafeGetAttrPos ln teamsWithPos).line}";
  #res = lib.filterAttrs (ghn: _: (lib.attrNames githubTeams)
  res = {
    inherit ghWithoutLib memberMismatch nameMismatch maintainerLess libWithoutGh;
    #inherit ghToLib libToGh memberMismatch;
    #x = ghToMembers "haskell";
  };

  prettyGhTeam = ghn: "[`@NixOS/${ghn}`](https://github.com/orgs/NixOS/teams/${ghn})";
  prettyGhHandle = handle: "[`@${handle}`](https://github.com/${handle})";
  prettyLibTeam = ln: "[`lib.teams.${ln}`](${libPos ln})";

  string = ''
    GitHub teams that don't have an corresponding entry in `lib.teams`:
    ${lib.concatStrings (lib.map (ghn: "- [ ] [`@NixOS/${ghn}`](https://github.com/orgs/NixOS/teams/${ghn})\n") ghWithoutLib)}
    `lib.teams` that don't have a corresponding GitHub team:
    ${lib.concatStrings (lib.map (ln: "- [ ] ${prettyLibTeam ln}\n") libWithoutGh)}
    Corresponding teams whose members don't match between GitHub and `lib.teams`:
    ${lib.concatStrings (lib.mapAttrsToList (ghn: { ln, onlyGh, onlyLib }: ''
      - [ ] ${prettyGhTeam ghn}/${prettyLibTeam ln}:
      ${lib.optionalString (onlyGh != []) "  - Only on GitHub: ${lib.concatMapStringsSep ", " prettyGhHandle onlyGh}\n"}${lib.optionalString (onlyLib != []) "  - Only in `lib.teams`: ${lib.concatMapStringsSep ", " prettyGhHandle onlyLib}\n"}'') memberMismatch)}
    GitHub teams whose name doesn't match the corresponding `lib.teams`:
    ${lib.concatStrings (lib.mapAttrsToList (ghn: ln: ''
      - [ ] ${prettyGhTeam ghn} <-> ${prettyLibTeam ln}
    '') nameMismatch)}
    GitHub teams that don't have a maintainer:
    ${lib.concatStrings (lib.map (ghn: "- [ ] ${prettyGhTeam ghn}\n") maintainerLess)}
  '';
in
builtins.trace (lib.generators.toPretty {} res)
builtins.trace string null
```
[^3]: With https://github.com/NixOS/nixpkgs/pull/456345 already taken into account

---

GitHub teams that don't have an corresponding entry in `lib.teams`:
- [ ] [`@NixOS/bootstrapping`](https://github.com/orgs/NixOS/teams/bootstrapping)
- [ ] [`@NixOS/channel-updaters`](https://github.com/orgs/NixOS/teams/channel-updaters)
- [ ] [`@NixOS/crystal-lang`](https://github.com/orgs/NixOS/teams/crystal-lang)
- [ ] [`@NixOS/darwin-maintainers`](https://github.com/orgs/NixOS/teams/darwin-maintainers)
- [ ] [`@NixOS/exotic-platform-maintainers`](https://github.com/orgs/NixOS/teams/exotic-platform-maintainers)
- [ ] [`@NixOS/nixos-release-managers`](https://github.com/orgs/NixOS/teams/nixos-release-managers)
- [ ] [`@NixOS/nixpkgs-core`](https://github.com/orgs/NixOS/teams/nixpkgs-core)
- [ ] [`@NixOS/nixpkgs-merge-bot`](https://github.com/orgs/NixOS/teams/nixpkgs-merge-bot)
- [ ] [`@NixOS/reproducible`](https://github.com/orgs/NixOS/teams/reproducible)
- [ ] [`@NixOS/risc-v`](https://github.com/orgs/NixOS/teams/risc-v)
- [ ] [`@NixOS/scala`](https://github.com/orgs/NixOS/teams/scala)
- [x] [`@NixOS/security`](https://github.com/orgs/NixOS/teams/security): See https://github.com/NixOS/nixpkgs/pull/456477/files#r2470081842
- [ ] [`@NixOS/static`](https://github.com/orgs/NixOS/teams/static)

`lib.teams` that don't have a corresponding GitHub team:
- [x] [`lib.teams.apm`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L59)
- [ ] [`lib.teams.apparmor`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L69)
- [x] [`lib.teams.bitnomial`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L100)
- [ ] [`lib.teams.blockchains`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L110)
- [ ] [`lib.teams.budgie`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L119)
- [ ] [`lib.teams.buildbot`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L128)
- [ ] [`lib.teams.c`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L138)
- [x] [`lib.teams.c3d2`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L148)
- [x] [`lib.teams.cachix`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L159)
- [ ] [`lib.teams.cinnamon`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L177)
- [x] [`lib.teams.clevercloud`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L187)
- [x] [`lib.teams.cloudposse`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L193)
- [ ] [`lib.teams.cosmopolitan`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L220)
- [x] [`lib.teams.cyberus`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L233)
- [x] [`lib.teams.deshaw`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L250)
- [x] [`lib.teams.determinatesystems`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L261)
- [ ] [`lib.teams.dhall`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L271)
- [ ] [`lib.teams.docker`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L280)
- [ ] [`lib.teams.electron`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L308)
- [x] [`lib.teams.flyingcircus`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L340)
- [ ] [`lib.teams.fslabs`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L372)
- [ ] [`lib.teams.gcc`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L383)
- [ ] [`lib.teams.gnome-circle`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L415)
- [ ] [`lib.teams.graalvm-ce`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L430)
- [x] [`lib.teams.helsinki-systems`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L446)
- [ ] [`lib.teams.home-assistant`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L457)
- [ ] [`lib.teams.infisical`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L472)
- [x] [`lib.teams.iog`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L478)
- [ ] [`lib.teams.jetbrains`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L493)
- [ ] [`lib.teams.jitsi`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L505)
- [ ] [`lib.teams.jupyter`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L516)
- [ ] [`lib.teams.libretro`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L548)
- [ ] [`lib.teams.lomiri`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L578)
- [x] [`lib.teams.lumiguide`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L595)
- [ ] [`lib.teams.matrix`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L642)
- [x] [`lib.teams.mercury`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L655)
- [ ] [`lib.teams.minimal-bootstrap`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L667)
- [ ] [`lib.teams.module-system`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L680)
- [ ] [`lib.teams.nextcloud`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L694)
- [ ] [`lib.teams.ngi`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L707)
- [ ] [`lib.teams.nixos-rebuild`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L734)
- [ ] [`lib.teams.octodns`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L753)
- [ ] [`lib.teams.openstack`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L759)
- [x] [`lib.teams.ororatech`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L769)
- [ ] [`lib.teams.perl`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L785)
- [ ] [`lib.teams.python`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L810)
- [ ] [`lib.teams.r`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L825)
- [x] [`lib.teams.redcodelabs`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L837)
- [ ] [`lib.teams.sage`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L856)
- [x] [`lib.teams.secshell`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L871)
- [x] [`lib.teams.serokell`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L880)
- [x] [`lib.teams.sphinx`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L887)
- [ ] [`lib.teams.steam`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L898)
- [x] [`lib.teams.stridtech`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L908)
- [ ] [`lib.teams.swift`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L917)
- [ ] [`lib.teams.tests`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L934)
- [ ] [`lib.teams.tts`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L941)
- [x] [`lib.teams.uzinfocom`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L947)
- [x] [`lib.teams.wdz`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L958)
- [ ] [`lib.teams.windows`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L968)
- [ ] [`lib.teams.zig`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L995)

Corresponding teams whose members don't match between GitHub and `lib.teams`:
- [ ] [`@NixOS/acme`](https://github.com/orgs/NixOS/teams/acme)/[`lib.teams.acme`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L38):
  - Only in `lib.teams`: [`@aanderse`](https://github.com/aanderse)
- [ ] [`@NixOS/bazel`](https://github.com/orgs/NixOS/teams/bazel)/[`lib.teams.bazel`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L79):
  - Only on GitHub: [`@ethercrow`](https://github.com/ethercrow), [`@kalbasit`](https://github.com/kalbasit), [`@profpatsch`](https://github.com/profpatsch)
  - Only in `lib.teams`: [`@boltzmannrain`](https://github.com/boltzmannrain), [`@olebedev`](https://github.com/olebedev), [`@ylecornec`](https://github.com/ylecornec)
- [ ] [`@NixOS/coq`](https://github.com/orgs/NixOS/teams/coq)/[`lib.teams.coq`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L200):
  - Only in `lib.teams`: [`@cohencyril`](https://github.com/cohencyril), [`@siraben`](https://github.com/siraben), [`@stepbrobd`](https://github.com/stepbrobd)
- [ ] [`@NixOS/dotnet`](https://github.com/orgs/NixOS/teams/dotnet)/[`lib.teams.dotnet`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L294):
  - Only on GitHub: [`@ivarwithoutbones`](https://github.com/ivarwithoutbones)
- [ ] [`@NixOS/emacs`](https://github.com/orgs/NixOS/teams/emacs)/[`lib.teams.emacs`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L319):
  - Only on GitHub: [`@matthewbauer`](https://github.com/matthewbauer), [`@ttuegel`](https://github.com/ttuegel)
- [ ] [`@NixOS/gitlab`](https://github.com/orgs/NixOS/teams/gitlab)/[`lib.teams.gitlab`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L398):
  - Only on GitHub: [`@xanderio`](https://github.com/xanderio)
  - Only in `lib.teams`: [`@globin`](https://github.com/globin), [`@krav`](https://github.com/krav)
- [ ] [`@NixOS/kodi`](https://github.com/orgs/NixOS/teams/kodi)/[`lib.teams.kodi`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L530):
  - Only on GitHub: [`@sephalon`](https://github.com/sephalon)
  - Only in `lib.teams`: [`@dschrempf`](https://github.com/dschrempf), [`@nvmd`](https://github.com/nvmd)
- [ ] [`@NixOS/lxc`](https://github.com/orgs/NixOS/teams/lxc)/[`lib.teams.lxc`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L610):
  - Only on GitHub: [`@jnsgruk`](https://github.com/jnsgruk)
- [ ] [`@NixOS/mate`](https://github.com/orgs/NixOS/teams/mate)/[`lib.teams.mate`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L631):
  - Only in `lib.teams`: [`@johannesloetzsch`](https://github.com/johannesloetzsch)
- [x] [`@NixOS/nix-formatting`](https://github.com/orgs/NixOS/teams/nix-formatting)/[`lib.teams.formatter`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L353):
  - Only on GitHub: [`@sereja313`](https://github.com/sereja313)
- [ ] [`@NixOS/nix-team`](https://github.com/orgs/NixOS/teams/nix-team)/[`lib.teams.nix`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L721):
  - Only on GitHub: [`@xokdvium`](https://github.com/xokdvium)
  - Only in `lib.teams`: [`@roberth`](https://github.com/roberth)
- [ ] [`@NixOS/node`](https://github.com/orgs/NixOS/teams/node)/[`lib.teams.node`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L741):
  - Only on GitHub: [`@lilyinstarlight`](https://github.com/lilyinstarlight)
- [ ] [`@NixOS/xfce`](https://github.com/orgs/NixOS/teams/xfce)/[`lib.teams.xfce`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L984):
  - Only in `lib.teams`: [`@muscaln`](https://github.com/muscaln)

GitHub teams whose name doesn't match the corresponding `lib.teams`:
- [ ] [`@NixOS/cuda-maintainers`](https://github.com/orgs/NixOS/teams/cuda-maintainers) <-> [`lib.teams.cuda`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L229)
- [ ] [`@NixOS/darwin-core`](https://github.com/orgs/NixOS/teams/darwin-core) <-> [`lib.teams.darwin`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L245)
- [ ] [`@NixOS/documentation-team`](https://github.com/orgs/NixOS/teams/documentation-team) <-> [`lib.teams.docs`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L289)
- [ ] [`@NixOS/lix-maintainers`](https://github.com/orgs/NixOS/teams/lix-maintainers) <-> [`lib.teams.lix`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L568)
- [ ] [`@NixOS/marketing-team`](https://github.com/orgs/NixOS/teams/marketing-team) <-> [`lib.teams.marketing`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L626)
- [ ] [`@NixOS/nix-formatting`](https://github.com/orgs/NixOS/teams/nix-formatting) <-> [`lib.teams.formatter`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L353)
- [ ] [`@NixOS/nix-team`](https://github.com/orgs/NixOS/teams/nix-team) <-> [`lib.teams.nix`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L721)
- [ ] [`@NixOS/nixpkgs-ci`](https://github.com/orgs/NixOS/teams/nixpkgs-ci) <-> [`lib.teams.ci`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L173)
- [ ] [`@NixOS/xen-project`](https://github.com/orgs/NixOS/teams/xen-project) <-> [`lib.teams.xen`](https://github.com/NixOS/nixpkgs/blob/8f87d1d5160c7a28197f78064cc9a5b3a05e908c/maintainers/team-list.nix#L979)

GitHub teams that don't have a maintainer:
- [ ] [`@NixOS/acme`](https://github.com/orgs/NixOS/teams/acme)
- [ ] [`@NixOS/channel-updaters`](https://github.com/orgs/NixOS/teams/channel-updaters)
- [ ] [`@NixOS/freedesktop`](https://github.com/orgs/NixOS/teams/freedesktop)
- [ ] [`@NixOS/gnome`](https://github.com/orgs/NixOS/teams/gnome)
- [x] [`@NixOS/nixpkgs-merge-bot`](https://github.com/orgs/NixOS/teams/nixpkgs-merge-bot)
- [ ] [`@NixOS/php`](https://github.com/orgs/NixOS/teams/php)
- [ ] [`@NixOS/podman`](https://github.com/orgs/NixOS/teams/podman)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456365
