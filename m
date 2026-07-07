From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: 2.17.0 -> 2.18.0
Date: Tue, 07 Jul 2026 16:53:31 +0000
Message-ID: <538662.r4647232574@nixpkgs.nixlore.dev>
In-Reply-To: <538662@nixpkgs.nixlore.dev>
References: <538662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538662#pullrequestreview-4647232574
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Release notes copied here for reference. Pretty exciting release.

-----

## [2.18.0](https://github.com/scop/bash-completion/compare/2.17.0...2.18.0) (2026-07-05)

This release comes with notable changes to the directories used for
looking up and sourcing completion recipes and helpers, allowing for
more flexibility and customization and fewer conflicts between things
shipping with bash-completion and third party/upstream/origin packages.

Files that come with bash-completion itself are located in directories
reserved for that use, their names ending with `-core` and
`-fallback`. Packages should continue install their files in the same
`completions` and `helpers` dirs like before; these directories
precede the bash-completion "core" ones in lookup order.

A new concept of `startup` dirs has been introduced. Files from these
directories are sourced eagerly on bash-completion startup. This
replaces and allows for more flexibility than using the deprecated
`/etc/bash_completion.d` directory for this purpose.

See README.md for more information.

### Features

* **_comp__init:** source system startup files earlier ([b09700d](https://github.com/scop/bash-completion/commit/b09700dda29b56fb89812e1215956a631cc7c848))
* **_comp_compgen_filedir:** automatically add `-f` on _comp_compgen `-C` or `-P` ([#1552](https://github.com/scop/bash-completion/issues/1552)) ([6d5fca6](https://github.com/scop/bash-completion/commit/6d5fca6eaeb4e33750a187072efceecd22e82346))
* **_comp_compgen_filedir:** support "filedir -X" ([ce28419](https://github.com/scop/bash-completion/commit/ce2841911c7a3f5a056b6a310038f0df17a8da42))
* **_comp_compgen_sysv_services:** factorize SysV service generation ([c4c8c4b](https://github.com/scop/bash-completion/commit/c4c8c4b54040d4acc2688ed8fc040330d964fe12))
* **aclocal,automake:** support versioned 1.17 executables ([94bbb3a](https://github.com/scop/bash-completion/commit/94bbb3a1b6fafeac96c27e1899dd5efc920a6a89))
* **aclocal,automake:** support versioned 1.18 executables ([9287b4b](https://github.com/scop/bash-completion/commit/9287b4be2d49be873aded3fb40f56380fd8f97d8))
* **apt-*:** update known options up to apt 3.2.0 ([c421d50](https://github.com/scop/bash-completion/commit/c421d508b6d922ee43364fd9e0d9bc3bddb5f56c))
* **apt-cache:** update known options up to apt 3.2.0 ([0ab85c5](https://github.com/scop/bash-completion/commit/0ab85c5ff2c39300acfce0afde2e65b707e314b4))
* **apt-get:** update known options up to apt 3.2.0 ([6a18e0c](https://github.com/scop/bash-completion/commit/6a18e0c0cf11c9be16616bc817f4613cb9ba95b0))
* **apt-mark:** update known options up to apt 3.2.0 ([644a026](https://github.com/scop/bash-completion/commit/644a0268c117c98a6915dfd23548a3a8b8def6db))
* **codex:** 3rd party fallback completion loader ([0f425bd](https://github.com/scop/bash-completion/commit/0f425bd37c2982b70f6c2ce865eeae0af05a715d))
* **copilot:** 3rd party fallback completion loader ([744602a](https://github.com/scop/bash-completion/commit/744602ac64dc24586e2492813751cc38a0aef2d7))
* **curlie:** alias to curl ([dd8f6e0](https://github.com/scop/bash-completion/commit/dd8f6e0bf8379403f434f732d568bc15c16b9809))
* **curl:** more option argument (non-)completions ([5099cef](https://github.com/scop/bash-completion/commit/5099cef13ff71d166243ef66777620d0f8e714b6))
* **dive:** add 3rd party fallback completion loader ([f817cca](https://github.com/scop/bash-completion/commit/f817ccabe8db631b96d4b84784bb0109339eebae))
* **doas:** add new completion ([f047b70](https://github.com/scop/bash-completion/commit/f047b70f140d2ca1186539f5e2bf86a0d797aa19))
* **doas:** generate completions as if we're root ([a705713](https://github.com/scop/bash-completion/commit/a705713f8a5785d8e0a373224138d24977bc5865))
* **encore:** 3rd party fallback completion loader ([1e54d02](https://github.com/scop/bash-completion/commit/1e54d027efbc47c6a7cd30b9937588d696be547f))
* **etcdctl,etcdutl:** 3rd party fallback completion loaders ([39f8ddf](https://github.com/scop/bash-completion/commit/39f8ddf18726c1f14d0fabb35538dbf9c38a8884))
* **helium:** alias to chromium-browser ([8600af0](https://github.com/scop/bash-completion/commit/8600af029c75fee141af9af6bc301d8c31e45551))
* **inotifywait2:** generate exclude filenames prefixed by `@` ([c1e2f1b](https://github.com/scop/bash-completion/commit/c1e2f1b47af4f843c0dd41e6ed066d67b99b76f3))
* **inotifywait:** generate exclude filenames prefixed by @ ([0a2c165](https://github.com/scop/bash-completion/commit/0a2c165378a74fa918ace3dc0779e7ca13212ae5))
* **ip:** Check /usr/share config path ([45530b0](https://github.com/scop/bash-completion/commit/45530b095fd0af2d4e6b2430f2eb2558c6ef658c))
* **jq:** --rawfile arg (non-)completion ([4f454d8](https://github.com/scop/bash-completion/commit/4f454d8427f82ebb7200bc91ed3d5d4cbfbbb04f))
* **jreleaser:** add 3rd party fallback completion loader ([e1c2815](https://github.com/scop/bash-completion/commit/e1c28153b74388f6f7de48c4ffe996aac891cb14))
* **mago:** add 3rd party fallback completion loader ([97c4c49](https://github.com/scop/bash-completion/commit/97c4c494f414363c66dd0e7e2f3485d65f54e879))
* **ogg123:** associate opus extension ([7d3ea33](https://github.com/scop/bash-completion/commit/7d3ea3376865470207dab25067209394c002b32e))
* **opencode:** add 3rd party fallback completion loader ([dbcea18](https://github.com/scop/bash-completion/commit/dbcea1828990155cf30c37b30d70ad5eb6b41fd2))
* **pnpm:** add 3rd party fallback completion loader ([44804ae](https://github.com/scop/bash-completion/commit/44804ae89fd032af6058cd8307080aa759a0a73d))
* **pydoc:** support versioned 3.13..15 executables ([bd60b26](https://github.com/scop/bash-completion/commit/bd60b26e6fb3c774c959ad3e7f8558485b60c405))
* **python,pyvenv:** support versioned 3.14 and .15 executables ([72a2e47](https://github.com/scop/bash-completion/commit/72a2e479cfe743ab870bf479adb3a3c27eb7e64f))
* **release-plz:** add 3rd party fallback completion loader ([c3c4066](https://github.com/scop/bash-completion/commit/c3c406674e92b4503b26202764de9da87fb3c41c))
* **rumdl:** add 3rd party fallback completion loader ([5ef9790](https://github.com/scop/bash-completion/commit/5ef979090e0ca6efb9d979c8447c74d902b18a1e))
* **skupper:** add 3rd-party fallback completion loader ([4237c9c](https://github.com/scop/bash-completion/commit/4237c9c206c44157e5ce64501789c7a67681ac35))
* **ssh-keygen:** -M arg completion ([b13bf99](https://github.com/scop/bash-completion/commit/b13bf99ac8f765fde880b464e41e1e64b1f1161d))
* **ssh-keygen:** -Z argument completion ([c763d52](https://github.com/scop/bash-completion/commit/c763d52dfd8934c59e8fa7f8d95142444d08dc8e))
* **ssh-keygen:** update -t arg completions ([4269a90](https://github.com/scop/bash-completion/commit/4269a90fa4d0920c330c90a679c18e8cafb19e7b))
* **ssh-keygen:** update -Y arg completions ([a73bcaf](https://github.com/scop/bash-completion/commit/a73bcaf1e1ee366362d121534ce1cc8e6dece090))
* **ssh:** do not complete -P arg (tag) ([7d26a86](https://github.com/scop/bash-completion/commit/7d26a86f3e971739f082c1e73c45f65ea887cfd4))
* **ssh:** include proxy in -O arg completions ([fc1df1f](https://github.com/scop/bash-completion/commit/fc1df1f56eb6361537f4c119d170cab16349615d))
* **ssh:** more option arg (non-)completions ([33f789c](https://github.com/scop/bash-completion/commit/33f789c96ae35991064c9ca91dfefd23595f3c0a))
* **sudo-rs,sudo.ws:** alias to sudo ([084cc68](https://github.com/scop/bash-completion/commit/084cc684071fcd025eae650bdf09429a8d3eb33d))
* **sudo:** more option argument (non-)completions ([216135e](https://github.com/scop/bash-completion/commit/216135ecb10457f247e33a40aa3247915ab095cc))
* support the "startup{,-core}" directory ([d6169af](https://github.com/scop/bash-completion/commit/d6169afc53799d79aee437e14be109698215a0da))
* **syncthing:** add 3rd party fallback completion loader ([bc5dfff](https://github.com/scop/bash-completion/commit/bc5dfffffe4e1d5e4b7305494a7e0743da4afcd3))
* **tmux:** complete src/target session arguments ([18b6da4](https://github.com/scop/bash-completion/commit/18b6da4f58e729ea82d8f9cc49dfd7fcfd692388))
* **tmux:** complete target-session arguments ([ced59c3](https://github.com/scop/bash-completion/commit/ced59c38e9d01c200e6bcb706a8df497aed6ff90))
* **ty:** add 3rd party fallback completion loader ([57a2b31](https://github.com/scop/bash-completion/commit/57a2b31e866bd5b01e85fb14844e2a9fe0c378ec))
* **waydroid:** add 3rd party fallback completion loader ([acc800f](https://github.com/scop/bash-completion/commit/acc800f023ab446775c4ab1db7c77db3d2fdc739))
* **xrdb:** misc improvements ([#1669](https://github.com/scop/bash-completion/issues/1669)) ([461f90c](https://github.com/scop/bash-completion/commit/461f90c6a75f2e09ab4f4262ff365c3ad0fac9dd))
* **zed:** 3rd party fallback completion loader ([83532fa](https://github.com/scop/bash-completion/commit/83532fa3bca18abed26afaa448e0f1bf75fff9a2))


### Bug Fixes

* **_comp_compgen_services:** fix no completions without sysvdir ([a2e2659](https://github.com/scop/bash-completion/commit/a2e26592218e1bebb55f18ab3e3b58f2fe7ec151))
* **_comp_compgen_services:** skip service status marks ([1ac9169](https://github.com/scop/bash-completion/commit/1ac9169593ff26985f31ba481aa889b9d64151ec))
* **_comp_compgen_sysv_services:** do not generate names in subdirs ([5557fbe](https://github.com/scop/bash-completion/commit/5557fbe488c10cbc07a604cc330e86ee1de17efb))
* **_comp_compgen:** clear the variable when no completions are generated ([c07bd66](https://github.com/scop/bash-completion/commit/c07bd661c41fc974163398ba868b22862fa8dd33))
* **_comp_complete_service:** fix init-script-action parsing ([#1499](https://github.com/scop/bash-completion/issues/1499)) ([91e075a](https://github.com/scop/bash-completion/commit/91e075a96d39d0234ada752a63937f63ea186eb8))
* **_comp_complete_user_at_host:** care about $cur starting with "-" ([277da58](https://github.com/scop/bash-completion/commit/277da58cfcfc0cca55adf7f3fff0b978636987c5))
* **_comp_load:** deprecate unsuffixed "completions/&lt;cmd&gt;" w/o ".bash" ([06910da](https://github.com/scop/bash-completion/commit/06910dab1b18cf10f4807dea93091fd81ef6531e))
* **_comp_load:** drop support for "_&lt;cmd&gt;" ([f245356](https://github.com/scop/bash-completion/commit/f245356d052dd506a27ae99a6d2f6b0c4fbea1ac))
* **_known_hosts:** fix spacing of an error message ([0463570](https://github.com/scop/bash-completion/commit/046357094cd4c10b9deb714594c409100cfedfe3))
* **_known_hosts:** work around custom IFS ([8171929](https://github.com/scop/bash-completion/commit/8171929827ede9b2ce861fec73f8572230d3c587))
* **_variable_assignments:** exclude invalid timezones for "TZ" ([d405a1d](https://github.com/scop/bash-completion/commit/d405a1dee04786846c88f1f02ff37dbafaa0d990))
* add compatibility wrapper for tail ([f6fee8a](https://github.com/scop/bash-completion/commit/f6fee8af6d744c1ddbcc4a947a125a897bbaaa6e))
* **alternatives:** work around localvar_inherit ([360192a](https://github.com/scop/bash-completion/commit/360192abe96f6d980e6df8a7fe85db755ce8d3c1))
* **apt-get,ebtables,iptables,mplayer,service:** avoid | and \| in sed ([ed64c30](https://github.com/scop/bash-completion/commit/ed64c30b5e77aa13cf7e0e89dab2b4ba19ea1614))
* **apt-get,gpg{,2},ipmitool,screen:** avoid \t, \r, \w in POSIX sed ([da40e7a](https://github.com/scop/bash-completion/commit/da40e7a85ed354a2c0ee78344164d8c8bce0c130))
* **ccache:** fix a wrong AWK condition ([c300c0f](https://github.com/scop/bash-completion/commit/c300c0fe2a994e27e679aa89a739ba1c12f25c7a))
* **cd:** Complete from . on empty CDPATH entry ([#1527](https://github.com/scop/bash-completion/issues/1527)) ([6f1eba6](https://github.com/scop/bash-completion/commit/6f1eba638f775b5729fb445d2a11278f97d79f36))
* **cd:** fix cdable_vars overwritten by another generator ([24bd420](https://github.com/scop/bash-completion/commit/24bd420adf2c06beec0672cbeac590f105792331))
* **cd:** work around bash-4.2 nounset ([45d1c93](https://github.com/scop/bash-completion/commit/45d1c93cd111ed5a1555b7319784dac13594380c))
* **compatdir:** shadow compat files of the same name ([ff1bf72](https://github.com/scop/bash-completion/commit/ff1bf722c6ecbf0d6fe491d345c08fa0c981035e))
* completion load precedence more ([0a15408](https://github.com/scop/bash-completion/commit/0a15408fb7d6f47d7f18f4b95ac6ecac7e9e1f69))
* **export:** complete options not at $1 ([832822d](https://github.com/scop/bash-completion/commit/832822dccbbca44d13dbbf3a4b6b63905dd74d9e))
* **export:** suffix "=" only when unique and already complete ([76f980c](https://github.com/scop/bash-completion/commit/76f980c3195289af25a5941d9bcfcdeb40e42eb6))
* **export:** work around custom IFS ([2617d26](https://github.com/scop/bash-completion/commit/2617d26d339724eb5052a95fb0a7ad8dd64d0f43))
* **fbgs,fbi:** add mandatory semicolons before "}" in POSIX sed ([288e77e](https://github.com/scop/bash-completion/commit/288e77ecf72a640987b6f36e504bf7259888a5cb))
* fix non-POSIX sed expressions ([e999091](https://github.com/scop/bash-completion/commit/e999091668ee577d7b7461f0a1a4625c10c27753))
* **gnokii:** use double \\ in [...] for POSIX.1-2024 recommendation ([ab0483a](https://github.com/scop/bash-completion/commit/ab0483a1e1f19599aacbb4c5725bca7b2d977eda))
* **inotifywait:** add `-t` in `noargopts` ([0295129](https://github.com/scop/bash-completion/commit/02951294d39fd96faddc7614f5771475cf2863a1))
* **interdiff:** move to fallback for the upstream completion ([11987a4](https://github.com/scop/bash-completion/commit/11987a4de6ee7e4242e463336025bf7d0dde8609))
* **invoke-rc.d:** avoid using non-POSIX \| in sed ([db928dd](https://github.com/scop/bash-completion/commit/db928dd0215c714f17e71e9e0424d245cf9ad443))
* **invoke-rc.d:** fix a bug of generating existing words ([dfb903b](https://github.com/scop/bash-completion/commit/dfb903bfc9033d6f113493b30083d45d1b83ee1d))
* **ipstables,ebtables:** fix filtering of chain names ([213a1d2](https://github.com/scop/bash-completion/commit/213a1d2904de4990ccd44344a688849d3aeaa9d8))
* **iscsiadm:** separate merged options (--logoutall--show → --logoutall --show) ([#1612](https://github.com/scop/bash-completion/issues/1612)) ([0a7ca44](https://github.com/scop/bash-completion/commit/0a7ca440b1186d19ec9c0e5ddba89a1c58b0dd60))
* **jq:** --indent arg range ([d02e405](https://github.com/scop/bash-completion/commit/d02e4054fa94efaa027167b731e1d3ad7374bb29))
* **jq:** missing hyphen in --monochrome-output ([ef69198](https://github.com/scop/bash-completion/commit/ef6919887a8fc1f430d474bba667e12af3d70ed0))
* **lilo,mutt:** remove unnecessary escaping \" in sed regexp ([b8f6ef2](https://github.com/scop/bash-completion/commit/b8f6ef282eaeb41af48fe5e0ecf81b274128701c))
* **lintian:** fix variable leaks ([e0e916a](https://github.com/scop/bash-completion/commit/e0e916abb093b3fd33d8f37ce7b4ed6c51fe6682))
* **lintian:** use compgen -X instead of sed with non-POSIX \&lt;\&gt; ([b6f34ef](https://github.com/scop/bash-completion/commit/b6f34ef9b83e5c682ae7a993f14936da12fd7f41))
* load from more new style completion dirs ([10377fc](https://github.com/scop/bash-completion/commit/10377fcd15ab02ac199f0c3b4e484d01676e4ef1))
* miscellaneous fixes after separation of directories ([c4a8fd0](https://github.com/scop/bash-completion/commit/c4a8fd00cf7ccfb87a211b6ed2db3dd250c407b3))
* **nsupdate:** fix typo "_comp_com{tp =&gt; pg}en" ([3b1ade2](https://github.com/scop/bash-completion/commit/3b1ade20e9b95d471b76fc99369e3d63746e43c2))
* **pkg-get:** avoid double expansions ([fb5e32c](https://github.com/scop/bash-completion/commit/fb5e32ce308260c3c1131dbf971213c87f6c5303))
* **pkg-get:** do not check the command name as arguments ([a86175d](https://github.com/scop/bash-completion/commit/a86175d6d49b635f5f397334d16366df45e7ef48))
* **pkg-get:** localize variable "file" properly ([c37bed1](https://github.com/scop/bash-completion/commit/c37bed1f352a83bf36afc7a65088dc1c42219dae))
* **pkg-get:** work around localvar_inherit ([7881795](https://github.com/scop/bash-completion/commit/7881795f562017bce000cc3d063076b01c5f6f23))
* **pkg-get:** work around nounset ([cd5c28d](https://github.com/scop/bash-completion/commit/cd5c28df700cb5d4626d2fc110664741c3bf3bf3))
* **povray:** work around bash-4.3 nounset ([8f85887](https://github.com/scop/bash-completion/commit/8f85887d02dc9e5739c067d3281850be562040d8))
* **service,{invoke,update}-rc.d:** fix regressions and refactor ([1ee269f](https://github.com/scop/bash-completion/commit/1ee269f86e4cb6d048c86d6b483a46b868aba200))
* **shellcheck:** avoid non-POSIX \> in sed regular expressions ([c0b3620](https://github.com/scop/bash-completion/commit/c0b3620e0b8dd082f074cfe57f761b7a9bbd0583))
* **tox:** move completion to fallback directory ([be397c2](https://github.com/scop/bash-completion/commit/be397c2c046ac2bd37a28e29b1ce6655f9a475fa))
* **tshark:** rename "_cmp_cmd_tshark__{ =&gt; mut_}{prefs,protocols}" ([dfacd2b](https://github.com/scop/bash-completion/commit/dfacd2beb74be7cdeb43d49cbeffb79f2cfe2a5a))
* **update-rc.d:** fix the usage of the X optarg ([0f47959](https://github.com/scop/bash-completion/commit/0f4795974607cf4ba93cb9f32b0318b65325fc31))
* **xrandr:** remove wrong \ from character range ([cc75da2](https://github.com/scop/bash-completion/commit/cc75da2097ef0c2c89f6fa105872ea60426aca24))


### Performance Improvements

* **_comp_compgen_filedir_xspec:** avoid double negation `!(!(...))` ([b24305d](https://github.com/scop/bash-completion/commit/b24305dfebccbb2bcba66f9838704187489eaa4e))
* **filedir_xspec:** avoid double negation !(!(...)) in extglob ([c53259a](https://github.com/scop/bash-completion/commit/c53259ae58e545b0b7577e5d41a483f1f16c953c))
* **nmcli:** reduce uses of the "tail" command ([e3760c2](https://github.com/scop/bash-completion/commit/e3760c2f26ebf2507f2e1f17076bdfb7e3b99206))
* **povray:** use glob matching instead of grep ([25f3bb5](https://github.com/scop/bash-completion/commit/25f3bb52a09e76bc8f8c3f4f87bbf25bd1a2f14e))

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
