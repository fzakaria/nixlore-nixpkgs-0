From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 29 Jun 2026 19:29:30 +0000
Message-ID: <490985.c4836231741@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4836231741
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The following changes have been implemented:

- [X] Options directly under `routing` or `install` could be considered "vendored" options - they add extra glue to make the module feel better to use
- [X] Wherever reasonable, internal logic ("glue") should be exposed through `defaultText` or `readOnly` options
  - `install.settings` now houses most of the `mkIf` logic that affects the install configuration (localPlugins, dynamic provider etc)
  - In order to make this work, `install.settings` is a submodule with `freeformtype`.
    - `install.file` now contains the logic to generate the install configuration from `install.settings`
    - empty lists (`[]`), attribute sets (`{}`), or null values (`null`) are now filtered out in the generation logic to allow definition of typed options with default values
- [X] Extra care should be taken to ensure that options which look similar (e.g. `routing.{file, files}`) are made distinctly separate
  - `routing.files` -> `routing.extraFiles`
  - `localPlugins` -> `localPluginPackages`
  - `routing.finalSettings` -> `routing.settingsDrv`
- [X] if services.traefik.routing.extraFiles are declared, routing.dir is **not** set, and routing.settings **is**, automatically merge contents of files.settings into routing.settings. Modules can declare enableTraefik options as routing.files, and it will work with either routing.files or routing.settings
  - Done. A new `readOnly` option, `routing.finalSettings`, is used to merge everything together. 
- [X] Make sure that the option description formatting will apply correctly on https://search.nixos.org (the `{.note}` syntax)
  - It will not. Formatting only applies to the nixos manual, but the `::: {.note}` portion is still omitted from s.n.o 
- [X] Increase UDP buffer sizes to the recommended modern value, ~7.5MB
  - Done, also changed to use `mkDefault` to match the `kubo` and `caddy` modules
- [X] Change `fetchTraefikPlugin` docs example to fetch the [traefik demo plugin](https://github.com/traefik/plugindemo)
- [X] Rebase on master
  - ~~I wasn't able to get this to work via rebase on [@TheRealGramdalf]s local copy~~
- [X] Resolve merge conflicts
- [X] Fix nixos manual build failures due to `{pkgs, config}` references


### What remains to be done:

- [ ] Move the module refactor note to notable changes (the refactor doesn't actually break configs with one exception)
  - Add removal of `useEnvSubst` as a breaking change
  - [X] Place redirect in doc/redirects.json correctly
- [ ] Fix option descriptions as applicable, mainly figuring out how to make use of `::: {.note}`
  - [X] This syntax will in fact render in the NixOS manual, under Appendix A. The fences are also omitted from search.nixos.org, so in theory they could be left in - though I'm not sure how to make sure the warning stands out on s.n.o only, without affecting the manual
  - To locally preview the manual, see https://nixos.org/manual/nixos/stable/#sec-writing-docs-building-the-manual 
- [ ] `# TODO` notes have been left in the traefik module, traefik test, and traefik documentation. If any of them need clarifying please let me know.
- [ ] The section of the traefik docs uses the non-existent `example-author/example` plugin - should this be changed to `traefik/plugindemo` as well?
- [ ] Optional: In addition to the nixosTests, traefik provides unit tests (see: https://doc.traefik.io/traefik/contributing/building-testing/#testing). These could be added to the package directly (as part of the check phase)

### Final Checks - just before merge
- [ ] Ensure that options referenced in documentation (option descriptions, manuals) accurately reflect the final option trees
- [ ] Squash commits/fix git history
- [ ] Probably a good idea: Manually test migration from a config with the old system to the new module
- [ ] Probably a good idea: test the new system with an actual config (I can do this since I'm already using the option interface from the original PR, which is largely unchanged). This should hopefully catch any issues with a more complex system that the tests may not have
- [ ] Possibly a good idea: write a brief history of this and previous PRs for historical purposes
- [ ] Thorough review by a third party (not previously involved with this PR) as a sanity check (once everything is ready to merge)


### Future PRs
- [ ] `localPluginPackages` do not currently have any tests associated with them. I believe it's up to @jackrosenberg as the creator of the plugins interface
  - The `pangolin` module acts as the de facto test for the purposes of this already large PR. Direct tests could be implemented in a further PR
- [ ] Probably a good idea: Update the caddy module to use 7.5MB UDP buffer size as well (it is still set to 2.5MB)
  - Source: https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes/_history 
- [ ] creation and auto-updating of a `traefikPlugins` package set, see https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4037987602


Let me know what you think!
