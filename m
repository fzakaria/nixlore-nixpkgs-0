From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Update yarn-berry to 4.14
Date: Sun, 26 Apr 2026 15:14:39 +0000
Message-ID: <513716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513716
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating Yarn to version 4.14 broke all packages that depend on the `yarnBerryConfigHook`:  https://github.com/NixOS/nixpkgs/pull/512685#issuecomment-4319558204

The culprit: https://github.com/yarnpkg/berry/pull/7089

Upstream projects will need to be updated and their lock files will need to be migrated.

- pgadmin4 (unreleased) has updated Yarn in https://github.com/pgadmin-org/pgadmin4/commit/79e490c5fa6031af7baa83f04f751bdc790dc408
- mastodon (unreleased) has updated Yarn in https://github.com/mastodon/mastodon/commit/048700da2f95e492a81fde902f4d48c278763a6d

Most projects in the Node ecosystem have their package manager pinned to a specific version. We can simply provide that specific pinned version to all dependents and then we will be able to safely update Yarn to 4.14. I am creating this issue for tracking this effort:

- [ ] actual-server - [4.13](https://github.com/actualbudget/actual/blob/master/package.json#L123)
- [ ] affine - [4.13](https://github.com/toeverything/AFFiNE/blob/canary/package.json#L96)
- [ ] anki - [4.6.0](https://github.com/ankitects/anki/blob/main/package.json#L99)
- [ ] ansible-language-server - [4.12.0 at v26.1.3](https://github.com/ansible/vscode-ansible/blob/v26.1.3/package.json#L1149) - [pnpm at v26.3.5](https://github.com/ansible/vscode-ansible/commit/afa700ff78ad0839df446d18cb26e71b28559af4#diff-7ae45ad102eab3b6d7e7896acd08c427a9b25b346470d7bc6507b6481575d519R1124)
- [ ] cockpit-zfs - [4.6.0](https://github.com/45Drives/cockpit-zfs/blob/main/package.json#L13)
- [ ] corepack - [4.11.0](https://github.com/nodejs/corepack/blob/main/package.json#L19)
- [ ] dokieli - [4.13.0](https://github.com/dokieli/dokieli/blob/main/package.json#L125)
- [ ] eas-cli - [4.12.0](https://github.com/expo/eas-cli/blob/main/package.json#L37)
- [ ] electron - [4.12.0](https://github.com/electron/electron/blob/main/package.json#L148)
- [ ] element-call - [4.7.0 at v0.18.0](https://github.com/element-hq/element-call/blob/v0.18.0/package.json#L143) - [pnpm at v0.19.2](https://github.com/element-hq/element-call/blob/livekit/package.json#L159)
- [ ] gitbeaker-cli - [4.10.3 at v43.8.0](https://github.com/jdalrymple/gitbeaker/blob/43.8.0/package.json#L73) - [pnpm in main](https://github.com/jdalrymple/gitbeaker/blob/main/package.json#L59)
- [ ] grafana - [4.11.0](https://github.com/grafana/grafana/blob/main/package.json#L480)
- [ ] hedgedoc - [4.12.0](https://github.com/hedgedoc/hedgedoc/blob/develop/package.json#L28)
- [ ] home-assistant-custom-lovelace-modules.advanced-camera-card - [4.9.1](https://github.com/dermotduffy/advanced-camera-card/blob/main/package.json#L201)
- [ ] home-assistant-custom-lovelace-modules.horizon-card - [4.5.1](https://github.com/rejuvenate/lovelace-horizon-card/blob/main/package.json#L4)
- [ ] insulator2 - [4.9.1](https://github.com/andrewinci/insulator2/blob/main/package.json#L105)
- [ ] joplin-cli - [4.9.2](https://github.com/laurent22/joplin/blob/v3.5.1/package.json#L13)
- [ ] joplin-desktop - [4.9.2](https://github.com/laurent22/joplin/blob/v3.5.13/package.json#L13)
- [ ] katex - [4.1.1](https://github.com/KaTeX/KaTeX/blob/main/package.json#L58)
- [ ] learn6502 - [4.13.0](https://github.com/JumpLink/Learn6502/blob/main/package.json#L36)
- [ ] linkwarden - [4.12.0](https://github.com/linkwarden/linkwarden/blob/main/package.json#L3)
- [ ] mastodon - [4.10.3 at v4.5.9](https://github.com/mastodon/mastodon/blob/v4.5.9/package.json#L4) - [4.14.1 in main](https://github.com/mastodon/mastodon/blob/main/package.json#L4)
- [ ] outline - [4.11.0](https://github.com/outline/outline/blob/main/package.json#L396)
- [ ] peacock - [4.13.0](https://github.com/thepeacockproject/Peacock/blob/master/package.json#L109)
- [x] pgadmin4 - [4.9.2 at 9.14](https://github.com/pgadmin-org/pgadmin4/blob/REL-9_14/web/package.json#L184) - [4.14.0 in master](https://github.com/pgadmin-org/pgadmin4/blob/master/web/package.json#L183): #513717 
- [x] prettier - [4.9.2 at v3.6.2](https://github.com/prettier/prettier/blob/3.6.2/package.json#L223) - [4.13.0 at main](https://github.com/prettier/prettier/blob/main/package.json#L265): https://github.com/NixOS/nixpkgs/pull/513733
- [ ] r2modman - [4.11.0](https://github.com/ebkr/r2modmanPlus/blob/develop/package.json#L117)
- [ ] rocketchat-desktop - [4.6.0](https://github.com/RocketChat/Rocket.Chat.Electron/blob/master/package.json#L182)
- [ ] synapse-admin - [0.11.1](https://github.com/Awesome-Technologies/synapse-admin/blob/master/package.json#L13)
- [ ] uppy-companion - [4.12.0](https://github.com/transloadit/uppy/blob/main/package.json#L39)
- [ ] vultisig-cli - [4.13.0](https://github.com/vultisig/vultisig-sdk/blob/v0.12.0/package.json#L4)
- [ ] ytmdesktop - [4.5.1](https://github.com/ytmdesktop/ytmdesktop/blob/development/package.json#L77)
- [ ] pkgs/by-name/ti/tilt/assets.nix - [4.9.3](https://github.com/tilt-dev/tilt/blob/master/web/package.json#L94)
- [ ] pkgs/development/python-modules/locust/webui.nix - [4.12.0](https://github.com/locustio/locust/blob/master/locust/webui/package.json#L89)

If we pin the Yarn version we need a way to ensure we're supplying the same Yarn version as upstream expects so I am also adding a new hook `yarnBerryCheckVersionHook` to check if the version supplied in package.json matches the version of Yarn in PATH: https://github.com/NixOS/nixpkgs/pull/513717/changes#diff-55ab1a0c6cee02456a457c35bfd6df6fe58ecc57e2c56357b7f922eede182504

Pinning the Yarn version will also decrease the amount of rebuilds after every Yarn update.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513716
