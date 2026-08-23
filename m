From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: 3.8.3 -> 3.9.6
Date: Sun, 23 Aug 2026 23:30:17 +0000
Message-ID: <555896.patch.59357f6554eb@nixpkgs.nixlore.dev>
In-Reply-To: <555896@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896/commits/59357f6554eb591f8605129f3d2671265eb143a8
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/missing-hashes.json  | 202 ++++++++++--------
 pkgs/by-name/pr/prettier/package.nix          |  33 ++-
 .../pnpm-lock_prettier-oxc-wasm-parser.patch  |  55 ++---
 .../pr/prettier/yarn-4.14-support.patch       |  23 --
 4 files changed, 163 insertions(+), 150 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prettier/yarn-4.14-support.patch

diff --git a/pkgs/by-name/pr/prettier/missing-hashes.json b/pkgs/by-name/pr/prettier/missing-hashes.json
index 58edbab4eb91..7ceaee156ebc 100644
--- a/pkgs/by-name/pr/prettier/missing-hashes.json
+++ b/pkgs/by-name/pr/prettier/missing-hashes.json
@@ -1,86 +1,120 @@
 {
-  "@esbuild/aix-ppc64@npm:0.27.0": "a2ca52fdd0d14ed54b30f13cfa4792635cd3f5316194059c80693bcd004e303c30b687837cb50135ef7662977c53670ec6bfc62a199f905b06272326ecbc01e0",
-  "@esbuild/android-arm64@npm:0.27.0": "fbeff03846e18887d3f7e167e186ac31bc7ae4bccbc9e30c5f44d9070dd1b7f60162c73d4b05474fa7488a2e8b19b38f23a7f393cf7c4e4f742782c989c4dd58",
-  "@esbuild/android-arm@npm:0.27.0": "b89b4ed9ab236cb26c82714f691f9a34889091c486678bab3adc5732e6ca39c1c1981ca2986387025eb85605cef97da93c36134da8cbeb574531aeaac2e9d841",
-  "@esbuild/android-x64@npm:0.27.0": "b4567ca295f9aad8b75c1c9586c9219c6494859611d03c906a1fc31dffec8120591f37e4ff2f3e8329027662ab3501a8f4cab6d35ddae10b2422296e974df716",
-  "@esbuild/darwin-arm64@npm:0.27.0": "5bff3ed7158f73866f9a4e80a8a407f0ef326c34ece1bd6b62a792b219471e0e58f852e256823a3e8fb6a667a9b1f5b901ab2247c0bef3e4df079328ded3035e",
-  "@esbuild/darwin-x64@npm:0.27.0": "bb723cb91f9f76905d7e61125e7a01a9b1e43501e48bb4411e7df87c3e6b1520114d9dba1bb1eedb41412a894f5128294e31f8fe8c9e614d7f8e10acf2729e6f",
-  "@esbuild/freebsd-arm64@npm:0.27.0": "a48ebc756ee45f74c2edb47674a99288ff48438622afdf9cf6f36a9b260558ec06c09645dfbee84fc7389be53b174907a2bc3f5cbc3e729720d512fdf2d73c31",
-  "@esbuild/freebsd-x64@npm:0.27.0": "baa873cde5d6902b130e6193afa3d15db82d0fc9d87e83cf53330a85ae813f498fbd8ed287ac302b745ce9abeb7d551b49da9ee6029c4f18cfd7aea6c593b44c",
-  "@esbuild/linux-arm64@npm:0.27.0": "9a2086d7f044574bf92a841d9e904d7ab556561400f45faa60999d3c26bb88fffb0b0c23d50fe7fd8f5af9d2c8dd42293b1956118fa1703c6c6106b5b166affd",
-  "@esbuild/linux-arm@npm:0.27.0": "fca02378927bd2b9e79044aa4d8d12a86a7166cc170ca181840749a0336f1fe934c0b57903447642d4a0c78d89efecf26dc6267fba615e6c34844cd33d4e5ef2",
-  "@esbuild/linux-ia32@npm:0.27.0": "84592030cafe4df7acc412fe6896c409d6759bcb1ddeea0399413dc4ca351e592aa4cb98cfbc62cbf6d96cf45440ad64a20e5b6680b2ba268cd3f73439245865",
-  "@esbuild/linux-loong64@npm:0.27.0": "61e5964361208c18201b794bb1adc94b49f0522b9d07ff7d3172c639cb6745c93cccdfcc1e235574b73a98f7b84ed34a24bb4f4aabaf83232f5905e7040da2a1",
-  "@esbuild/linux-mips64el@npm:0.27.0": "4c7d2f27e2985bae6a15a8575dd009c574d8b37f4a10a192eb8eb6c99113b32d9a1d0dfc75fcd686c1f6f9c8156d690ed8488ae7b44f47de47787df2afd8a0a2",
-  "@esbuild/linux-ppc64@npm:0.27.0": "3b89ad3037e6293965c3228538886164ed499ae54471520c0c3a37d05d7485ca148c9e08dcfbc8eb5479d12e4ae4d5d786b8dd854f031548a390ae7f59c505e5",
-  "@esbuild/linux-riscv64@npm:0.27.0": "91a6cf3ed8b9c98f1cf9056c160c070581f3020a29c1bd8e664a8a13414bd2dd5f1a1ad95c4ce6bed8849fb7a82cb195c47cd6bfada61876a76668371636286b",
-  "@esbuild/linux-s390x@npm:0.27.0": "0be7179d33e7a985b717e6dd4a40ce6315714cf41075ef455f60fad88217fd9455f0d6434109b270c33979255361b8a894f1152bfa629798ae520fa97e98a71d",
-  "@esbuild/linux-x64@npm:0.27.0": "591315fd88c446bb5940dfcf9878116bc60d757b72566f905dc93aeb2b9e7b9998bd70442aa5f7772a102c87ecc131d7561941c2aeb475786a91651c0666bdcd",
-  "@esbuild/netbsd-arm64@npm:0.27.0": "54fdc4bcbe40945c6ba84ec133c94be1e8dec7dc1bde6d5d8675244e72689640300e99485c4feb87f118ffbe8ada58a519fe99a4342cdca052636da587fb2333",
-  "@esbuild/netbsd-x64@npm:0.27.0": "7d2a840fc0c9977555b4afb3070c56fab56765f5b10d9a93b6cbc78550e47366e5bc1b6221df1895a19a5a9de856780ac1b7e8634e4d54416dd1db26d3001831",
-  "@esbuild/openbsd-arm64@npm:0.27.0": "ae418b74912c55b0445bdc0efa4f183c2ee5af6c2a09057380c8311421ccb57f0c38170f2bb035ebf05d51864704570a5917f617b779135ed312bb1ec2917d3e",
-  "@esbuild/openbsd-x64@npm:0.27.0": "178c015043f641105d280a2b2649f46b7d3666a130ab1f808969d83f55d44c8d15fb0971905c4a594eb56b5b4ea805ddc03cb8c504650e5a7167fca3675d548b",
-  "@esbuild/openharmony-arm64@npm:0.27.0": "736634e14e01e13f9567e751b53bea51a511aab5b63ec73cbf499d252badc3695c573ce70b88d3a6e4b5b991ece2f11bc9152b8e4ee57b0c863df846af73e360",
-  "@esbuild/sunos-x64@npm:0.27.0": "397ea01ebf2d2a6359d04e6498eb12b5e0ad68688620a73392b72bee9c1ff4e8435d6717dd6148344f8c918eed40fbdcfabe05a378bc121c6572d146b3cd6672",
-  "@esbuild/win32-arm64@npm:0.27.0": "0764563ecbfcad9c5468ff73e415a5ab2379471d5eccc6077baa81efe7965954da040f79095bfc021a8d717908b7c19cee80017b1dca8fdf1dc565f47d7334c1",
-  "@esbuild/win32-ia32@npm:0.27.0": "94252e06dc62e4b3774f2d881bb5cac43c430895f32e61b53ad06f034ed75dc87a45891cf1c0281388e2ca39e7d44e33c42bf4e113e67001359be5a4542ffa93",
-  "@esbuild/win32-x64@npm:0.27.0": "fd6554d61494458b8f08e6bee8ea5d08b4885f9f9ed765caab9b13430238f7a0d6cb85136eaef439acfed7740abe864d2ba198d39e12a405d73abde641e7f448",
-  "@oxc-parser/binding-android-arm-eabi@npm:0.125.0": "6ff43763cca0b1c8ca86e126db259cb604135e33c2151fd700d7492161af9c144f0214252c0c66025532788667297846f740399b3f075a6a0302dfb9cde3a261",
-  "@oxc-parser/binding-android-arm64@npm:0.125.0": "49a8a368d6d826b7052eeffadcfd6004cc24268e6d6ffb1959d480c902bca597242f0ef1267d6ae1b60477641429c842dc1cbf33b639320b7bacf17e3f1b8589",
-  "@oxc-parser/binding-darwin-arm64@npm:0.125.0": "d9f41dfb1fd7639903aec3d5ce440a408c9681459f55bac1c97da1a2a7106e19c4387a3686d78dd735dcb1b1698722d07e8ce973ea68a37ae3bc6dc57d144aa3",
-  "@oxc-parser/binding-darwin-x64@npm:0.125.0": "e0797ff4f2d7671717603e5e611176c7c4982b78fccc3356c05f8f0c168ac1f47e5eec4751f12d885be214c1c36bf4bc6c163724000084a8cd64796fa84b07ad",
-  "@oxc-parser/binding-freebsd-x64@npm:0.125.0": "515e3133b6db6e9539ee04a63f27efa8f7ab049cdddb8ddb8d746baa89cdd4c336a75a48dc6269e2c1c3b1ffe2390f86c211615b114f763d7b1c44896a560dc9",
-  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.125.0": "ba8a51e6ff74e81294257eb123441d1bbaa74d5b800e29ee6ef2b4e3b96ebfdcd84e15dda6f3ba4f6063bab088e9889cdce5fe6b351b0d9fd2a14392dc9a18b3",
-  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.125.0": "0cea4f6b9a1bb0f51929c01bbc37c79e1822727e3659a927c50317436c349b4972726a1e1318a8c32fcb554bc570cdb5451c50f480514283dd2e64a395cb13ab",
-  "@oxc-parser/binding-linux-arm64-gnu@npm:0.125.0": "be490df3c5778d4fab023d7b4c277b398fd8fb55e9e61c1f4c27ba62e7ae627c53c1846096ddce77223fe3dc4baba09e2afde4c3778b70297d59708659ad71e3",
-  "@oxc-parser/binding-linux-arm64-musl@npm:0.125.0": "c98e6f4ad3a4c780e55425fcbc127ecc20cede7c75d340ef3249424fde831c2dccba3d3fb0c8b48ad1f185d93e12ba70e05d8569414431c2e067debceec98def",
-  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.125.0": "bd0d00ed0c75f424e26ddd8badefe80e345fbcbdefe9b6a5d872e90775d10d6ff797daa393d2c6158ab8cb1b7f88dd09cb4631601e254ce0c6d61a4bf925ed38",
-  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.125.0": "363576c9612bd36bd870134a3e0fc69b29feeb958a467ea8fd02425364cb6bf33b9a870e8a530c813d6f9742d0980add5393a2aecea254d29b95e6adf9032dbd",
-  "@oxc-parser/binding-linux-riscv64-musl@npm:0.125.0": "fb8b7307478537640fd0a617f32c62faef1dc014eaa51a13bdc325444b39074c51317be69df2ce38eeae8d5b9c1b172fcc95bcdda4d718c7e9895de5a11493bc",
-  "@oxc-parser/binding-linux-s390x-gnu@npm:0.125.0": "39e5d72eaca1b28851fa9d00d3b5d6bca317bbfd390c421215e7153204d0e7d5c1228108d998876b36dfdd9399f9761d338e6c67cd8aee08cb2d62a713fa45bf",
-  "@oxc-parser/binding-linux-x64-gnu@npm:0.125.0": "43bf4a3efbd42656560357dc2a84d90189fdd07dc0c7cd24a0e45060bd8b61123e210af458ca8ada99c1147ea361c14bd86c86e9360e45a32cc9440a10dc5cca",
-  "@oxc-parser/binding-linux-x64-musl@npm:0.125.0": "64d1e08bd8f67d53a173a1eb67b4f2743afda6832bb0fc7ea3996d0821e5f3b9e5d7f55594e17e303cc3057219c903ca5a34221a96064403ca21361e41e37709",
-  "@oxc-parser/binding-openharmony-arm64@npm:0.125.0": "49cf95d5d9433a423581ffaae921bb9a894836da786f178086d326799be4f7370061a12856e1cc6cd2c213117614bf9419aba9420347fe3de38f0b7a191723a0",
-  "@oxc-parser/binding-wasm32-wasi@npm:0.125.0": "b7eaba3d967e41d4edbb8530cbcca56aec2047cd6d77b66dc2e8769f1644db95a841a28b9edceb0bc4eff403e057448ab19c29d3ffeaf5e5269bee6dd274b537",
-  "@oxc-parser/binding-win32-arm64-msvc@npm:0.125.0": "c42b9f91a19d9ecc1346d799b381ed05a7e0b081a6984eed1c171123e6ad99a507e132c93cd2935360d8580de9b8a8238ab89870580acaa4f791f3346d98a548",
-  "@oxc-parser/binding-win32-ia32-msvc@npm:0.125.0": "1671a8aa624c7bb75c0fddb91247a64c0060865a2ec005b8ae8f1c1b6366054326a28e85e8e74ff638bb5a8549a21f4128612d88404ebb8cead77b0d025ca268",
-  "@oxc-parser/binding-win32-x64-msvc@npm:0.125.0": "053cf4c93299f728628617b7f47a69927981b44cc2fc2ea6ca08f3017bf6949b169e75ffbba10ad0fb918a6425e2fd4fa37868519bc8e55c90631c27415c6801",
-  "@oxc-resolver/binding-android-arm-eabi@npm:11.13.2": "7433ba278c276c8727ce61d380b468ce7c0a8d95178710978229c5e9474a6a36fcbc13c220d25bf027d423eb54ae5ed665fabc2203f429bb55f227f50afb7a85",
-  "@oxc-resolver/binding-android-arm64@npm:11.13.2": "3f809e1faf8078fbde69dbf8fc6874587a99707153010f6c1adca0759fe20860f8b4d47830f9055215801903c3c663e6c141bc83d327a0726429e4c322ab13c6",
-  "@oxc-resolver/binding-darwin-arm64@npm:11.13.2": "bc623cbf2983d133f1db852f9526e861c3eba1868687ac18c176995f9963677a7cb8d21dcde0409579bf348461610469f66ae9754dc0378efa30a1761280f8cf",
-  "@oxc-resolver/binding-darwin-x64@npm:11.13.2": "576dcb841d09e5a20d76b9b8aaa245ef8c7b51a22e9fb03780e0bc9fbfc24a097cc947d8e8d02a31739f08e269e9031fc4c45fcdfad81a83fbc11504573adb5d",
-  "@oxc-resolver/binding-freebsd-x64@npm:11.13.2": "4003ff07f4faf4e8fe4176ca8f37cc0c16365852f5a24c082f761067b922451cd227bcfceadd7d2ac6ef65ce6a96177cddf42f03595761ea65127a5fbfb09d88",
-  "@oxc-resolver/binding-linux-arm-gnueabihf@npm:11.13.2": "8ab3605ee226f3486f449d96f440b99bef0335640d2babebc3a180ea25cba34e0ea1b117e702b8f62e6ce889b3cdcf309010dc7f41cf2bdbcbf48206e669f23d",
-  "@oxc-resolver/binding-linux-arm-musleabihf@npm:11.13.2": "1e556acdfc4e68c6dc139ae48c2ddc754a2852bc6c4857baa2131971910353e711cfd546e63b610dade6c012e90f750643ca9739f4f72472038f40aaaf8d72b7",
-  "@oxc-resolver/binding-linux-arm64-gnu@npm:11.13.2": "8ff507dde692731dec867437d649bc1a5a3d7cca7136e129291a88812356a875388255ab2c00b03687649c32e07b94a7d780cc8c305513889bdd8d344d2fb329",
-  "@oxc-resolver/binding-linux-arm64-musl@npm:11.13.2": "1f8741d4ef260e24485b3d8304b8ffdd8ca8e0ee98ded0e0462e53da48de52500ed4637a104e3cd3ba1c62c59b89407c76f9bb82299a949c5bf2c27210bb50ec",
-  "@oxc-resolver/binding-linux-ppc64-gnu@npm:11.13.2": "bf9b9ade08c7b8bc11c613b46ee911544760c2d8b2f5947353fd13482f14a6f969afde66d7277deb8a469e09bcde2ae95d855623e75d24e0152b49176508a221",
-  "@oxc-resolver/binding-linux-riscv64-gnu@npm:11.13.2": "d1018d409b429194be4e84a6b7549ce364f72130de567071d7722c594e5b2478d8897cfb5c726732aeefcab8ad5995a6ef3e207c8ae39a839397635a457ae67a",
-  "@oxc-resolver/binding-linux-riscv64-musl@npm:11.13.2": "e3f05778e0f54eaed054876f2588be7241d58578d23c6f1d5905cf3e15d1c297586ad668015cad5b0c461869ef72b0b61429da68eac3bcba9a9951aeb899bb9d",
-  "@oxc-resolver/binding-linux-s390x-gnu@npm:11.13.2": "12a538c9e7cf53967e48053adc3f8ab54d2538ef9ca7946a02beb530f7eb0f822f5267875363d99dc58f0552e438f4173073a3592537891c32960ef40a19fe40",
-  "@oxc-resolver/binding-linux-x64-gnu@npm:11.13.2": "3ebb57542dcf4c2ebf0ede033f022e9ada9c3c26fd9e69e78dda59644419b1996a379070bf2f8689bb9c7942b4c02f820078a5a9ec0214dcdc838347cf6926fa",
-  "@oxc-resolver/binding-linux-x64-musl@npm:11.13.2": "882bff960eaa7392dbd25df5a69886ac1613360d406b32a6b548cda39772c0d2d407584930e4d2909c55cfff6f2db9b8519c0c94f55dfdd284cd3852614fc40f",
-  "@oxc-resolver/binding-wasm32-wasi@npm:11.13.2": "f252f01fde4b40d046a31ec70dd2493545a18b5d7da70b970b9311741701827219e4e27aace84cfb669b37360968810396993cd4e30a5c13832a68691546d419",
-  "@oxc-resolver/binding-win32-arm64-msvc@npm:11.13.2": "e23db915180d06f88c38d7b71e0397ba3ffdc6af2b15346662b4c3eed43cb6087893f0bddba333a26a87389f8be5314e68089439e6fc53e2b327eb3438320d68",
-  "@oxc-resolver/binding-win32-ia32-msvc@npm:11.13.2": "1e8c27b77cf8fb53e42e07295c23c1ececdad06fd2049e8efad6f0d7d6bbc790e53d034ff6835a686369e08a6f2e0ee5603a210b491e524d144d581b664f3834",
-  "@oxc-resolver/binding-win32-x64-msvc@npm:11.13.2": "ae00dd7c036b55c54c85be7c5a53b1af6a52967a9b0b3f95371c30f313bd642db991a3390f0874552fd800cdabc4dfd8238a2de0bec4a3aa7c7d852fca5be6c2",
-  "@unrs/resolver-binding-android-arm-eabi@npm:1.11.1": "5c8769703d724915224711f718085f541d8558e95d8646c6cca5709f1f7dd00ce65d0e2d0bc03bb1c0c74d22d70d54cfc490176dbb7c6f5d06072365ec7ef6b6",
-  "@unrs/resolver-binding-android-arm64@npm:1.11.1": "7ab93a01b7f4cbc99bfaf8cd35a1454f78826bb2840f0387a19491cb4835b16d81d30ca2b4b71a43643f58aaceb83a63cd89274a3f16637e35887e67a93ea21e",
-  "@unrs/resolver-binding-darwin-arm64@npm:1.11.1": "f8bd59a69ca200f9590a94de5699a0cecbcba120f5b82b2295468d36f943be48d957a8ca466f3fb30466abafee4a9672831c382ff9dea4ccdaa0a92992bb41b1",
-  "@unrs/resolver-binding-darwin-x64@npm:1.11.1": "423acf3a8032b6bde50fabcdeccd4c1954bbede56f8c2fc5134621fd957f931a08ad74b3690762e3e18e2f5f31f35dc93b826a1c2626031d218dc4b16d415efc",
-  "@unrs/resolver-binding-freebsd-x64@npm:1.11.1": "d6b88ea9447328f4f5e373e77524daa52d5630ecc7035ca67121082e2017a91dc9e3fd7b8230e41f1307137ee7487b0bc0c8a922dda1b77b01f735202486e36f",
-  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.11.1": "d4a3248f64ab92ea680b3bd5f74c19f15c8f82eb1628e32aeaa058a7fd2efdbba4b5d4e011e453389e42e79cbf00847c79a172ef66d8c9b555feada7a2693772",
-  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.11.1": "1426c4a182922d16b684cfaff9a2d1cc6ddb06eba6fbe966d8d5a88fc0ed6660f4742c7d90659dc14f9f152132fcbde4afd483b5d0c8aa22eedd1154b0f3c632",
-  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.11.1": "baa3911178e6462c8d682d3ec182e95fc33f308d5b50662f07108a9a5572d365c97604932887113053fada46949580fabc9ca704822c714160ba8eee0387b286",
-  "@unrs/resolver-binding-linux-arm64-musl@npm:1.11.1": "cb7763961f472f201e885753c3daf72231990c65fa5112a76a996f7c5754f2e6688cdc58f1861b05b5f176dae9255e34a860c40b21401318395eb4939759e46a",
-  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.11.1": "148d28b05c5d50bc4d429f5da3e675b1285387b54c8e5363d7c288b53f2f38688bf9472ac5f2e4ba7fa3c3d7f19bac19738b1815a8973ba29c6bae76990b66f7",
-  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.11.1": "40ba923597ae297b7be85de1769025578e16af29def72060e7603ec3311fefe537c9608520e771291e934af7e64e3a52d74ccb5ee1f7a657ba2f2a2fcfbf3df7",
-  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.11.1": "193da09875cf4ce3ea9ef24a141f9235da9095808b157b4dc83ce431f97732f2d19f65d4030771187d1a8424f6843e8a50ac6ba2ab4391271f80680c1166b2d7",
-  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.11.1": "c376fbbfbe0909844c188f23eec33c937fbf4a1f2fe81418726aa9bab91b44d9411ec98560ed73aaf15fa2082483fb0907a335535449623e3e4a604ee18b7ac3",
-  "@unrs/resolver-binding-linux-x64-gnu@npm:1.11.1": "c3011171259f4f4c5c1751e565fd6f0ec203558484234cc438279a26f6fb2ec0d4bbed72ed9bfbc9967e43351fd8e3aa716269b8e670a7c9421ff64a1a9123eb",
-  "@unrs/resolver-binding-linux-x64-musl@npm:1.11.1": "27da30650ec1e6378bc47665a944913839ef95e9af1bc7892f6ad3fd7cd10468d5b4da8caa03f83e3c56e03253cae4034ba1ee64d3ceb19a3656f31d362eaabf",
-  "@unrs/resolver-binding-wasm32-wasi@npm:1.11.1": "ca69e8caeed033c074d9413112264fe1c0bdaaedb4fa9e6f5bcbf3a64ee98fa8261a6b5e54c3d7b7144cf020217c9a89f308086ec64d11d78480bd5885dc2e1a",
-  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.11.1": "4aabb2e8c80590650bd2b46f205f24e9f345ead68e7b53c20adb219d0c3f030c605d5434f3895fde68ebfa521ea97ea6da974e342e19487086da6a16332860df",
-  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.11.1": "5b364708ea2985d0e59f235a00e05bf3668704a81e9d32e8929980c84fd0bd67102c2041337b08e266a8bc4883ddf618ac7cb5e1f64614d8f9861cc4e3208905",
-  "@unrs/resolver-binding-win32-x64-msvc@npm:1.11.1": "92ff0d27efe168480a14c8d705c0f68624f01251bdc5f8f41bbd6c7ed8ea23effb8481f01eb93270896822397fe2fd78a427c1756ecabc3cb13a746c918b5949"
+  "@esbuild/aix-ppc64@npm:0.28.1": "98a9325bec976ebe1cbbf2441fdbe895b36733919b9df7d62e7b73a1e199810affeac17d172cc5cf61196c9b1ede8073ca5d088ca52b14800b76f49bacc480b3",
+  "@esbuild/android-arm64@npm:0.28.1": "ec3e3c62bc684a09393ca10a0f64b166938f66e4b1972f6db63bf55463bf039736549d9808e50996eb0fedea70744b466aeb816c44e78f2b5d232aeb9929e3ac",
+  "@esbuild/android-arm@npm:0.28.1": "cda56884826ac2aa5dd3be5df9e89834df3b46515cf14099ddfc5bcfc80122d4f8d74b3831a0ac447d87dda73ae90fba49dc4e352b11240c2b055cdca69a0a02",
+  "@esbuild/android-x64@npm:0.28.1": "7f2ba14ba06fd3f2faff467e6fceb2466cd44d1d6039ae1c01f24336a5a1ad0f9c3721000331ded3f250587e4be5e7194d68dd33c55339dc26e1200e13e16d2d",
+  "@esbuild/darwin-arm64@npm:0.28.1": "9798bd013921f8dc5126eb12eba4ddfce9198d11eba6ae844f66d25919d5d26be2aa46b4da8d442ad0e7673e88b2f3d9e505d71692cd030bda9a7b762921c05d",
+  "@esbuild/darwin-x64@npm:0.28.1": "aaddefac25e025e309c71dc5c7074d8c295f44779e41add06dbf65d48b2a6a72b579266748e7f0ab3b2be1ed07be8d541e954f75dda2a2992f36f4c805d91fe1",
+  "@esbuild/freebsd-arm64@npm:0.28.1": "a325b7833f978b62bf25157ea5a951e29b9b0a1db9665ee52498644c9b250977ab6f21c049137d0a271bb0442b3e6d6148c257bace84476196b46570ce837d62",
+  "@esbuild/freebsd-x64@npm:0.28.1": "f092ddacd0bc715f443b62382dd8ba8f85d272f62caa47f603e85b9c5b14fef67c610523006ca88cae19e2829fe41a2a0ae92b7c158ef1038c714552dea57554",
+  "@esbuild/linux-arm64@npm:0.28.1": "bfda225d3101bb3ed5a74f979d50564a17ccf3799ad65fb968c5b15c9ceb9077c105a9bb5763d42f33f1917ac709e5779cd2112e5420188963568e80ac8439f8",
+  "@esbuild/linux-arm@npm:0.28.1": "b440cf89adf6dd1079bcf7d9aa915f70f467002bbb69bda21f4a3d160c9ae93bc6d8eb73b2831c8607fb1527d8ada288d907440e36969cb60000e4df85b7c549",
+  "@esbuild/linux-ia32@npm:0.28.1": "4329d81cf06331e537c8ebb571a9d4ca968811bee7c7cb4f975b8343c9f7649a8b2b9902b0974be0e2224656b1a0d21f3b191304db8cec52d006b80061faf4c2",
+  "@esbuild/linux-loong64@npm:0.28.1": "76b4d0f2cf716576181065e3fd2d6ffa9b0d0c39987e8d3d1b8d1e8aaa2563779cd4f861c881e3e7a9302f2d03d5543b8f726a99603e6aa754c8154772d0f434",
+  "@esbuild/linux-mips64el@npm:0.28.1": "59825a73d04187818c6fb53b22e2915a4c0e6c8fee9017d75dcafbdc66699f2765377faf801495d69952230935557f58360481a7edd78073816270aa8bd0cbee",
+  "@esbuild/linux-ppc64@npm:0.28.1": "3186d54b33d9b4849d6fe4fa2aeed4966a4117f9a27bf2d59f07f3ea651a9724a2eb9aaaf98813aac6dc726710a337bfc2472dd714262894fabf498a369fbd74",
+  "@esbuild/linux-riscv64@npm:0.28.1": "f01572cf6398b466d44bfa68dbc5f56a37b74e645673198f7ba157d215ccba35ea46e220a2526008d5679cef47a4368dd46480d4ba4c7330a491d215fe3f649f",
+  "@esbuild/linux-s390x@npm:0.28.1": "aad20d457c0441d7bf2f6c8dbe74297d4c3a3c90cf709a971a4a19b2c70497bf91ac4a80fa6168ccf6063eb284ea0f41f2293283e8351348369af551ffe6f3cf",
+  "@esbuild/linux-x64@npm:0.28.1": "d361ac73388af397803dc26242265c8f00fce91d9dd587b04d230c686294585c541f43dee706e23f8d56754e3a3da653b00b3f55855182d60deabc024acf19f7",
+  "@esbuild/netbsd-arm64@npm:0.28.1": "73e2d620958bcb61367849046397dee40dbd9bd6d0d4172bb87ef90ad644ed16e48386debd1ef0323648358fc617c0d8fae58be984774a2e8622712c7ab7f04b",
+  "@esbuild/netbsd-x64@npm:0.28.1": "663a35913d3d3a2f566d31ec00477954cc570f386d56a5ffffa1d7bb58bccfbe241780fc429c2e41463cef5d1d422ca02fe174df970932b46d225ff0bd333b65",
+  "@esbuild/openbsd-arm64@npm:0.28.1": "8add19644eca9a23cefc2a109644df802c626cc3460adef6f030ce72d1fcb127a4ff2b14a21cb51bbd68ec5a652f0bd7105c1a0d76a30f44fbf822c010096cd9",
+  "@esbuild/openbsd-x64@npm:0.28.1": "ad12be1ed38cc61410aa6210f88b8aa8dc3e6ee717dce32dba6e7cbaa57414af6e5314e7cdf9baa4affafe2d6a88e230d361a0ddadf76d06070b63bbf0a97cb2",
+  "@esbuild/openharmony-arm64@npm:0.28.1": "5ecd637058887c8458ebc7e95c67adee2397ebd8e5f6c302c17816eeb77963b1feeaff4e3f7823c0d85f0fc10771caa96175e2f0909b00e60ca5d90d22690a15",
+  "@esbuild/sunos-x64@npm:0.28.1": "e3286191315e30471e9cc176281a5d7acf5b877a95ea2868195024548a984e08b0214ea90e504e5bb5c595f9d3da9a5b961b52f79988702036b59233378580c4",
+  "@esbuild/win32-arm64@npm:0.28.1": "55e83fa2b63511bc3d2138ff84091b452936072b5b8e24405a5669f04355263b3f452861c13fc0c01ad80ebeb0df069da0318631386c9d66cda8ccbeca0fa82e",
+  "@esbuild/win32-ia32@npm:0.28.1": "dcd2579f97b8b5217e807d3a069461635ff6c1f13bc6e678fb0e385db4bf569afbbfe9f54ee512f0e120c6cc2689889725b8e2efdb17e3bb1603cffb58a4b6b3",
+  "@esbuild/win32-x64@npm:0.28.1": "1d7e7661663e2b0d814550e461fd06b814b3ac1ffda1e84468da3b7c29a1ad8a6067a8b7dcf6e66e38918b43a440c6302052f1bdb40c48a6d49a82c616e12f2d",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.137.0": "f342139ec2520c580bc2156433217f23a832fa8e12815fc59628821dc929ab22e122ed5b088abc094f913ee10ba171fc69150ae0663ec8dcb669b07e7d37c7df",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.139.0": "0695b419a1c86d399120dd054c2034deb88b308dfe1d22e3d00c1e50bcd261d7a97e2d639f1bdc019a037a460d74f799ded7ad469c3025fdc4b3e609d859754c",
+  "@oxc-parser/binding-android-arm64@npm:0.137.0": "2f1a26cb5936fedf20511c8680726f788858c979eeddada8fa449aad1f52635f51bff777f0d58e7f56bdd3650af0fedaae6610a16d207b088f7c10bf1c50559b",
+  "@oxc-parser/binding-android-arm64@npm:0.139.0": "3e5dd6db73427b4403e80eb9b9ab25447b94ce3ac24c5ed3becb06be7eb5d7c56082173330dd83bcf75250d07120052e3a8cc9ba87144d74237ba08bcab1c215",
+  "@oxc-parser/binding-darwin-arm64@npm:0.137.0": "594845efface3dc87b81f96929ef723d544caefedcd033cc98eabb5211ccb6ce201ccecc16315940c02f7a5ee3720fcb0ee966045c4b658643aa48b112c3db1a",
+  "@oxc-parser/binding-darwin-arm64@npm:0.139.0": "1d75a2520eb1f607a83a5e366e237c9797c2b255eb93ea3de5f2e5193d194ce71804e8e6e6a4a46bcec553c535a3482f59fa67910d7627f9bf15cd4342d17ba4",
+  "@oxc-parser/binding-darwin-x64@npm:0.137.0": "e6e7d0a82e6f6d63e5cc5a28d28cb78abe97c184735d6b74ff427e9c5145838e9ff51231f45c9deb214884e067c39c0aa2beef8d6a72f151c98e1c354dea71c1",
+  "@oxc-parser/binding-darwin-x64@npm:0.139.0": "5a951760a2a07d238134daa20317c02e56bf390a71c4d9248652ba5e81b5c44dd6c5a3759347b940d31e7dc06226bdd80f956f3a5c2bb41460eeb60b2b86c5ea",
+  "@oxc-parser/binding-freebsd-x64@npm:0.137.0": "6f2afd209f63ef68c2197917b2a1acd60ad670e0787c727d97b39368fe7bec10bcd4b198d8acc762ae475a3dd3adea68be17935f7c359fe763de3dd9f3e26292",
+  "@oxc-parser/binding-freebsd-x64@npm:0.139.0": "1648a0ed098298cb2c50be9cf71d685603fd04c281f2bfbd2be5126c7e8b95dbc3cdb9b5da8c88182ab3c0c44a63e3e0fe60355ca548348d46accaa56aae8a5f",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.137.0": "4ac0a561d10012c7c80f35bc30dbc99815db7fcd9790b25dc6f3e4f6e08b4a5a1708e764f04b5782687f5804a6449e49005ca463e60ffb8e44bc34a2041f4cf4",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.139.0": "ab8fec130127eb5b720e2c2ab8f2ab336facf533cf696cbac37e1e79c39bb43d8280ab9e545a0e29216b3cba1d46234dbcf0d6b0c838e9c4ce88b84ae94dd963",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.137.0": "a25c63205293be06f7da4f6d06421c0610bae3d12f2d38ff9498c77af4aa1431ed4b7184241ab726b135bb3da8b3e23dfa93785306e304fcb7c14085b8e183b8",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.139.0": "cae72723b4c6a1480ff47ffe67db1de28d9806f202f8137b9d2e8b078812761ac91434b5b8fbe8f920bf11dce8b60fbfbd5d6bc32ed57fb6725199ba93ae097b",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.137.0": "a5a75336a211b76a413f2def44880af3f235006664ef2f1423efdf9d39228e1fd81ae8dd83b0555dd68e725a124c7a066dabdb75f5e1ed0839e22362ce86d74d",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.139.0": "a7c2205b2cf8d571eef21db0f0f924315734d7e03aa36ee1428faa5e0a29da01ec7f094df572c0d6753efe94e5da935ea6f54bfa93648f0885bf564ad91021a0",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.137.0": "c2352091b8edd81a787dd691d361f8d6de9cf96b58bd1bcf361c8a5f396ac0a10abc980de7f8aab35aaffddecf4f742b9ca9d735db6707ad76c9b0746341e09a",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.139.0": "7bcaf60e0177556054f7b97a175cb52637c998dcbf7d0975cbe24c33bf04bef8f261d764c2c47c2ba4cb941f83ff4f2b15a9d85714a65b2a2721894eb79336af",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.137.0": "5fc0f1975eeaed85a07b2eb98974587d8da31326c3f137cde3675b71784b1708f2b058597a01371a3f47aa88f3384395eb7be47ed61bc28ecf6867b8d7bdaebb",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.139.0": "de58c90b1f4b75319d1cadd293ca542e79c308cdbd76cb12a9b6d58863990ef1c13e8f66e93780009641c30fab220a500889c3db3e5c01731c8836ea8b4365a7",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.137.0": "da09b3c91dcd3549f8350974882df24f0bfa043f6001f4497277f21fc585698c2b637068cec25aae59af619b53a4d2026c49f8ca2379d7fe3fa7b7f4ec3c0bd6",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.139.0": "6a2fc5e16a6e14bac4e3a21e04bc323fb2e3a0ff0c6627897638d784a7f029d6ee32bd714361a40de017fb1f81f5c2b9ce58dd66b038576d546b36f8573c54b0",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.137.0": "5d8f3df301a79cfa57b5ecab5eebd7601e3e8c0ec982e8e71e8c1a83f8f05e7a50725c47b92aee623719d25eeead168e2344cd69beee0e93a7d96b46a6068b06",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.139.0": "cba039e5f1e0268e250e19ec5fe3ec0c64c69edd4b8c47566b5ec7f3a890b71e7f23f50f1a7bb5ddb1b3a205dce0edab5f60a24463c67f93350f354ba6cec41a",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.137.0": "2a264e87ee624616472a9930d2a1173a2576f3fba85690adeccf5c32d93df840eb917f148d002474702258f9d2f93aeee097446b0cdabd1ab422f7e5cd16e31d",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.139.0": "254d0540e4bcc31ea2d04844c5229990d9aa30a3344cade1a92cb7e609b5515d26e9a4d9b3b985613435944f637cfd1842c28a4c754576f59e7c1dfd857318e6",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.137.0": "a780f2f589c9987edc681c02040dbb91125e759a4cef22c56258618607d51a0ef2b1e7e678fe44f08c9adc382573ecfeef23a56ebf12e7074b12149d013cbd13",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.139.0": "7be14a5e556a1a5ef3a3a3962eb8854345ccc7338f769a9f1e1b13eba97319061b07a9176b0eb8c5250bc9445b8165e42f48645eb126611c62bb53311b638d10",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.137.0": "a5a8c2c33a61ab7b3fe4492ae4507c707f656e783cd184956c09d807545030275a2602ef6b6a0e32a8892550e5379080938f58ef71a705d55cca614e5d8bbcc0",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.139.0": "c19e2345c8ca3de2e95716afff1a45c923f17ddedfa96b4075531c6cccee1bc939447fdfc01d1d1b10a6ec6a9c668d9c0829e5856251e3c1fb6aaae6b3db010e",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.137.0": "2c680e2eb62cfbda8262e99ddff0703fe9c1475018b902733e11d55fb6773b2f54e0fbab895ff3d305dbd228a57e03a94bc4e9c585f242575dac2766a2843920",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.139.0": "a66067a9ecc2d722bc0680a5b31e3dc0ed052130b7a2a73242b483c9462374ea19431fb268db2aff97f00eeb0bbf2a247c086f9810d5ca06c6ffeed584a32df3",
+  "@oxc-parser/binding-wasm32-wasi@npm:0.137.0": "83d44e5b24c26dc4ba63d07935b531f526778ae7f420bcfc8836268b6a05802945eba12706750c0244dd4a660670d27f72ac3d66a8a95fb418ab8b65838333a8",
+  "@oxc-parser/binding-wasm32-wasi@npm:0.139.0": "85106188c657524435dbaba2ef7351440e65c5f1d3129ffc6fe7cdd764ba67ce40c9f168cee5a660c5cf8b3487938ac3dafea850b5b0b871b299af24126e9c23",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.137.0": "b484dd6f3763b9b35139c2ce0a20aba5cd61c41ad982c8ebf64f2813408516ca48931e36442015d6c4f215567fd57c48991c53a722a27e8637e13a9e4c0a9d15",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.139.0": "1df40790952bd621fef7b31b41693385c1e90b3d72db47aa3272145ab63541757cb317589f96bf57556d525f971ee4bbe270ce3b122edfd5c5b14436d56e443f",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.137.0": "ae6b21ce2eeb05b6dc2a47b61160aea2bea430fd5eae30be5b1c84b8fb29ecc430e60b2185281fa7ad3200c2f898f2d61561e1e38c2c7e3ab460650e3405d52a",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.139.0": "02252fccb53ff2c60e3633972d7db28874d78f6574b88ef9ccea4f94cd77f59d08f9e312bbe980b8cd490782bba1e20b4fed74e1c18e88d300d0dee7d33e0c6c",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.137.0": "e925380b7dbd977f8c25d11c65dfb1832a82b7868f1170e43d1fcc00cc1fc3c5e64eaa8c21940a0c58f3984eb2e0e447aac58bb9cc26e3bcc28116ce4ef8fd06",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.139.0": "b36ac6b0f3aeb77a57a2313a8dccada3565b65b908ab92ca90293df19093b923c36617e8828e935f83c3f94e1ef3db1a39c56c68ae8c41bff651544c1fafc116",
+  "@oxc-resolver/binding-android-arm-eabi@npm:11.21.3": "7753c5536f77492993647d75ecf63997fc2c28cc0f19526f714d187c326f28fcbdc41356cd0558b889fb5e002957e66ee4d9584b84a135f0ecb5b83a64077404",
+  "@oxc-resolver/binding-android-arm64@npm:11.21.3": "2283884a7140ad0fa625eaecaf1f7b3f89a5c605d2ba38f66336772f3acbd6035f437ee1b338fa22119fb79792f03a67a046c81d6affe0b3b397de6c19b03406",
+  "@oxc-resolver/binding-darwin-arm64@npm:11.21.3": "aef8175b317e31d7f07dc67382be8deb44a4380aa8f905b4db80b6d919d91612aebd7f67a55fd65183c82d23af183c447254c2828a2529b673e49a2f18521060",
+  "@oxc-resolver/binding-darwin-x64@npm:11.21.3": "fd7f96fa2e7e29e3a9e73394e79a988b2ba91243e193d379aff8cdbf0a2f2f3222b9ff4226b5dbcac6ccb401541e9899262ed1e4418bc69de980d63acaaec82c",
+  "@oxc-resolver/binding-freebsd-x64@npm:11.21.3": "67f3c8791ee8d202c9c9bddc45ff82af26d10f8718dc70090525faa6083c04d78aaadedc1b19e71757c0c38f2010d9f9ce5c40ced3a43cd6c6b6aaa4b671858b",
+  "@oxc-resolver/binding-linux-arm-gnueabihf@npm:11.21.3": "343434f09025f7f7f80c26bb1e6b34ee5704c9d81e7e5582cab8a18055887fa2e6a7c1d560cea3aee8cfd18180f65d622510186ebfdc0a270842c6290252c935",
+  "@oxc-resolver/binding-linux-arm-musleabihf@npm:11.21.3": "0680fed46aa5db6e8339e2436ad7382493bb701bb4d5481f6cf3056e0a6571ea3682b11e1c990ff24900c6418d3ac424ace2b0a43a660e33f32bbd9b0b6f56d9",
+  "@oxc-resolver/binding-linux-arm64-gnu@npm:11.21.3": "664db26300f8fdcb5de559b883a59517e725e46c9a018c9de187bd360e4229be11d86ed942d214c8110c0c7c3fa6ed35b3c832dc07b12eeca11eb6ddcade59a4",
+  "@oxc-resolver/binding-linux-arm64-musl@npm:11.21.3": "20c8322222a1ffd162b9ebcc390bc6de3705e0f3efef259b87d21e502cf448911da289e0eaeb49aa1173c6e86580c06e824e711c7ada637a055e01095329dbe3",
+  "@oxc-resolver/binding-linux-ppc64-gnu@npm:11.21.3": "5962128b365fba91c53dbe0d0c2898d48357d86799d9286255ddf23756480963ad51db5e1fa9acfabcfe30c742c37800450ad46d7b150b040f7caf4e54d6825c",
+  "@oxc-resolver/binding-linux-riscv64-gnu@npm:11.21.3": "cfc933789d035737e6ade6b229c4a09a6e35370c9f4b6b7f0f6631074fda83dce9739a918a904beec14eee874ff400e79d3c9003c4a9b733a30bf19122702ae8",
+  "@oxc-resolver/binding-linux-riscv64-musl@npm:11.21.3": "c2c3e4632a75307aa1c818e154713d993a862cc117ac6f498a80b713dd03558d90b6425650a38ff403e8a0bdab04632524777e4d5449b9c58c9557cae095533b",
+  "@oxc-resolver/binding-linux-s390x-gnu@npm:11.21.3": "034fb6020a70acbdec5ace9230fdfd8fe29f58767493884ebe8beb2f261a78cfa908fc2da9e52db1547c9d6535e9093d073a5b47ccecf61660faee90230d3875",
+  "@oxc-resolver/binding-linux-x64-gnu@npm:11.21.3": "095e91519ad47c8fd190d3b7429a34f89d45044ed61e5356ddcdcfd3366ef8581dc5ce6c84daefe0acfb48bc6860853c46d04906095617a3a9d68e0459ef6d70",
+  "@oxc-resolver/binding-linux-x64-musl@npm:11.21.3": "855a3c0b7bd5fe86f6544d7a6780009f0513229d38c38f59c09087771c01b03c14380f168e8f4f45619ce1a93cab669096b06b1029ba7c3881c16bd85777a0f1",
+  "@oxc-resolver/binding-openharmony-arm64@npm:11.21.3": "bb4ae4c1904799c5c522ab391d192ed6ae99d3c2589c885dad31a056a87e22391e3f83d7336c23aef87d43a26fe9fa823126048c15b5038382d0748f3c937891",
+  "@oxc-resolver/binding-wasm32-wasi@npm:11.21.3": "58838221e4b4218454e2106d064734aee24a704f6cba39fd936762ab4d4a3a832c075e75ee617172bd5c61f55208793c36d4c73b94eda66ef08566a712bce719",
+  "@oxc-resolver/binding-win32-arm64-msvc@npm:11.21.3": "c3f631b772bcc242a32d4206172f9a8ade522fe957d6fdad5525f172b7ffad9e65bb92ed81b881f8b2a709a57ad55dc63d2caa4ddc0d791ab9f66bd9d8b6aa33",
+  "@oxc-resolver/binding-win32-x64-msvc@npm:11.21.3": "499b5ae8adcc42957aeaca8068721dcc2d728940cd07bbe00a0d4bbebcebda88b1d36f7e28bc0f452747d06404bc7e3fc7c48a8f02a0ae42abb981e6d86807e5",
+  "@unrs/resolver-binding-android-arm-eabi@npm:1.12.2": "4890db75332b1e1ac63c638670616f0f056d11682d76e010d8889cba5d82325f507967414643ab73abc02b720d2ae3cfb97ace7923dacedd6d8de1aa37fedb76",
+  "@unrs/resolver-binding-android-arm64@npm:1.12.2": "6fe919620771ada502afbb049688db67c96380c7c560d694e23cdb5d1108b400f1e77bc2c574ac3036c0f78a3d245d0e844e8194645c1ddf89ad9cb3deb05876",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.12.2": "60880d85d28e5901c45ea220c1bd208384b3a82d0c8274c6dbae5d4e3f601949a5ef40393e4c9ce063484e11556df5acb51fc8bdea494f803ea10915ab02ea7d",
+  "@unrs/resolver-binding-darwin-x64@npm:1.12.2": "e6e1482d62db4bb31e4cadfa16028df55359a945408e04955bde9b53276d390fe4a7ede43f415b64d98a92b8bec1a6a69cfa8ac64161978a9ff19c84b97fae3b",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.12.2": "85102fd892f91678f4fe01f70e2217d681dea7934e4d39bb3c6dab39f9b322a1d84cad4c4817249dd2d0e153d3324b2658482fef211513f6c7c5c1a7bd48f621",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.12.2": "3d273c3a389e01fb90f76d969c65e1531ff1bb8029dcd9706b53500caddbd732a23bb32f3fd042d87188f3141a4be711a6b1eb14af64f41ae814cb876f610c74",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.12.2": "5a8a58dafac34a7a55f74ea875fc1f4dfdbb22d30a4e1dae4d49dc20040817ca604f5303cedb565e138873a377e88db1b76750c3e9aad6173214d15a257a6cca",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.12.2": "1ff2d49aaf57959f26503e5e3878ef01dfbd10e793dba4a04d69fdc9f3612b1d0294b6b4d722419e946da565b5f685625ef687b1b43723789836a392b61e11a8",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.12.2": "f46191bc4208b9b77220dc51a6facc989f87dfac6c2675aad1682bf085d11d4e2a7e0adf2f5780bde9aab1400afabf4f16851523405c18648169e12855892d54",
+  "@unrs/resolver-binding-linux-loong64-gnu@npm:1.12.2": "1c83bb3c1ffc8f8a6060e62811082d65e0c1e593a178a694da6961bb8e46bb7775bce40abd530b27c08790fda2a9bb6b72d94351033715c277563c30cffa678e",
+  "@unrs/resolver-binding-linux-loong64-musl@npm:1.12.2": "c2172ee6cd4012d5b2e0776b2f42ce2828609123309471528b60c6f7a61faac73764dd4889450c73c574c70569b5f452f9b0335419fbd3e2590121a6042d40b4",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.12.2": "2a78c28e0f39d12d7c0cf116738d3e805425c02c792be4e1ec9232e2ba24893d6601883455aacb94ef760c11adb75bc7e9aba6cc241f4b3e15ec9da53632321b",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.12.2": "5d054de185858014c724c3f996cc41c6ed2a6d92b1e7fe9c5eb35e3de743e23bd75652528764f490d50cbadd13a04777a3f661750fc3eaa427eb1e07681a044f",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.12.2": "fd8f949612d44b41ae5260118983be4aed2998fcb81b42013dbb0bb8634ab85264b0b1860514ddd8c01683c4c513732bd8aefb75e49e034e92df61fadf8be2c6",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.12.2": "d1ae887fe782f825761003ea85217b708638529497a12f5875b118cf32217bd4a007d00714b974f6e9804093804937450e7be4d68212e623cc72cbdae9264ad8",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.12.2": "653659c368174083a618dd6cdb09318c8c806329c25dd2ae81383ef7ac0f61220184ca69cf144c3c394211984bfb6830c9532b45d17a06c898d827a0f29a4c56",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.12.2": "16a73bbf88a74b29299acb43a821a67fef1a4165441747f2839e7335f2195f471cbe037d87efc5ee78f9e1e4ed80ea3ef46ced8072889490063a2eed816eb1e6",
+  "@unrs/resolver-binding-openharmony-arm64@npm:1.12.2": "47a1601c755887ef36aabea87405c867f192ff3aa9dc998a0c374df7ede415ddfd73c39b2f6a39f6f2a65bc71de50c629baacffcb5420a705bcd777d1b4863f0",
+  "@unrs/resolver-binding-wasm32-wasi@npm:1.12.2": "323b8cdd6aac5653784292c3e3a016263e5080b5ccd9f48fd0131c0769f35ec67024485c4062abb26e450091db00afc95c82cd9ad58ab0b1c56f7be60d034266",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.12.2": "ef9d756441026e667f819da9518a2d88ffa01d73c5c42dbefa12e8c41de26a8f4404aee1faad44f4b8baed7186b3896ddc99fd4f1622c25a4a2112cdddd9b238",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.12.2": "1172c46be7ddb3ceace1758b31ecb2e29d82ca06b9035f36310108b47dbb84bab8b85297382e65e49510af52ae18d8bdbf916590de6104cf4f6d818436cff0ee",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.12.2": "a16d3add7d4171c6fc4ac0a54c662b6f44475575e7af7346457b46ee03670812c829665b7dc8633eb982a90a074c36e2e775c103b0590710b72f9384588780d3",
+  "@yuku-parser/binding-darwin-arm64@npm:0.7.0": "af382c6ecef3e4559879db1c62d9fa3e5e1aaec3a4b8f8664983d6ac8c118fc5b4d5b2e2a225dd58f5b42014e27254348ec09a2a068c4df0e9dd1fa181bccacb",
+  "@yuku-parser/binding-darwin-x64@npm:0.7.0": "90f31b33651ed4cf0ec3db9ffa6bbe01fb6dbd5fdffc01d242030ceb37fa89a61b1c2571299e3f71a7826859f154e8b82c662f7cd20bc7c7c90dae424288d21a",
+  "@yuku-parser/binding-freebsd-x64@npm:0.7.0": "0f1cc0af65c46313df79109de18255fbced704f38f59895523ed403cb830db8b3cd2a5b066f3d2b79bf24b109c23f8d4138991d2f88ae16270dd771809a4e72b",
+  "@yuku-parser/binding-linux-arm-gnu@npm:0.7.0": "ba5eb44f36db037e4ca28381ee34907c8fc36d82c59388b0e09ee09ba37ccba07bca6f6b490b5718b31042d7821e2e3a491cc313ce04ee54bbdcd6546bb37407",
+  "@yuku-parser/binding-linux-arm-musl@npm:0.7.0": "fa8eedbaa87d38271893677c689297d10196a7468073d72f52b4341872046b3a5c21051993e8ccedba197234028be6e8cd2ddb70c9de2cfe6a5c57d449ba88bd",
+  "@yuku-parser/binding-linux-arm64-gnu@npm:0.7.0": "0b7565d83137016dfde9b5e3cee756700e5a715396a64d2244eeb2964c7ab202dbcb605e88843a6c8791e818f7cb85f0ebb96c7a189fa234890c01342cb4c9de",
+  "@yuku-parser/binding-linux-arm64-musl@npm:0.7.0": "d184ce4c84a9a72757b9ddc27086ba85c8ec7be6bf9938d2de455b48bdc55025d252e40ff4058844d36e29a6af0c75db4218d298e9daf241df0d4e7a256db07f",
+  "@yuku-parser/binding-linux-x64-gnu@npm:0.7.0": "fc83243b324e2d50d2cd943b49879e5c6539e01e2f90f04c973ea5f67252d67c397bffaff002fb4de6b6ad213cbea5e6b68dce9723403d92bee0f78d6d88c0d8",
+  "@yuku-parser/binding-linux-x64-musl@npm:0.7.0": "5e2c3b0e81a65e7b83ef5f30f1e40d180de0e60efa412ce2e69584755d0a7e4f1b6d49723be403ab7c9c3175f774b9ab4a7a1d5dc0565fba748c20620032e9f0",
+  "@yuku-parser/binding-win32-arm64@npm:0.7.0": "97e693d4d1c811d9756b5ac6c2b0d83c953ecf9f090171a539ca4bbb72f71d5fd360025fe879771ea5bbe60d5e3c8d99667b2c7b56b41e09b3c51464a2bb584d",
+  "@yuku-parser/binding-win32-x64@npm:0.7.0": "d6194d7d2f298e287eacef9b6a3c420da44a49c2b777e6f6d5ba7b037fa174a7fcd8d34a40bd05280ae4fc52d2bf91b2c870be0557c46d177637f0c8eae25564"
 }
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 1baf32402fea..2e33ae063f62 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -6,7 +6,7 @@
   makeBinaryWrapper,
   nodejs,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm,
   stdenv,
   versionCheckHook,
   yarn-berry,
@@ -73,21 +73,21 @@ let
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
 
-  yarnHash = "sha256-KQywjBgJcT6CXT8bd11wT26qmfLen8E/gXhPBA5TY9A=";
+  yarnHash = "sha256-OjJbhIVea5fnPWJsPynBYTPmPVZZz9gB/nHFmQJCAJc=";
 
   prettier-oxc-wasm-parser = stdenv.mkDerivation (finalAttrs: {
     pname = "binding-wasm32-wasi";
-    version = "0.99.0";
+    version = "0.139.0";
 
     src = fetchurl {
       url = "https://registry.npmjs.org/@oxc-parser/${finalAttrs.pname}/-/${finalAttrs.pname}-${finalAttrs.version}.tgz";
-      sha256 = "sha256-7qPLrjsQ6+F565/k4HbVtcbr5HDok5AcaR8W+zTy/SM=";
+      sha256 = "sha256-mQYWVK52hHi3gsXKpPxK7liQEg16wxKjY2hjkX9NPZE=";
     };
 
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_10
+      pnpm
     ];
 
     patches = [
@@ -102,9 +102,9 @@ let
         patches
         ;
 
-      pnpm = pnpm_10;
-      fetcherVersion = 3;
-      hash = "sha256-S9d89o5GNUGLoc9SBe58qKmbPEdGj3PEnQN+eADG4SU=";
+      inherit pnpm;
+      fetcherVersion = 4;
+      hash = "sha256-Vv6iiYCr/DS6sdQXaykeoPRbbqOVaVq2l8PK72mFjvo=";
     };
 
     buildPhase = ''
@@ -133,26 +133,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
-  version = "3.8.3";
+  version = "3.9.6";
 
   src = fetchFromGitHub {
     owner = "prettier";
     repo = "prettier";
     tag = finalAttrs.version;
-    hash = "sha256-7B8AnLPC2CcgdR/Jz0TvMhqYCCEf345U6xlWB7QaIqg=";
+    hash = "sha256-wuc6f8axnXPpdAyuH/YWgSC2HlrB4B/OATe6+lxD314=";
   };
 
-  patches = [
-    # Remove after upstream updates to Yarn 4.14
-    # https://github.com/prettier/prettier/blob/main/package.json#L265
-    ./yarn-4.14-support.patch
-  ];
-
   missingHashes = ./missing-hashes.json;
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
 
-    inherit (finalAttrs) src missingHashes patches;
+    inherit (finalAttrs) src missingHashes;
     hash = yarnHash;
 
   };
@@ -166,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    yarn config unset yarnPath
     yarn install --immutable
 
     mkdir -p .tmp/prettier-oxc-wasm-parser/node_modules/@oxc-parser
@@ -176,8 +171,8 @@ stdenv.mkDerivation (finalAttrs: {
     find .tmp/prettier-oxc-wasm-parser -type d -exec chmod u+w {} \;
 
     sed --in-place --expression '/^\s\+const installDirectory = await install(version);$/ {
-      s#await install(version)#new URL("../../.tmp/prettier-oxc-wasm-parser", import.meta.url)#;
-    }' scripts/build/build-oxc-wasm-parser.js
+      s#await install(version)#new URL("../../../.tmp/prettier-oxc-wasm-parser", import.meta.url)#;
+    }' scripts/build/hacks/build-oxc-wasm-parser.js
 
     yarn build --clean
 
diff --git a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
index eb2197f9dbe5..984a35565027 100644
--- a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
+++ b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
@@ -1,61 +1,68 @@
 --- /dev/null	2026-05-11 13:04:22
 +++ ./pnpm-lock.yaml	2026-05-11 12:52:25
-@@ -0,0 +1,59 @@
+@@ -0,0 +1,66 @@
 +lockfileVersion: '9.0'
 +
 +importers:
 +
 +  .:
 +    dependencies:
++      '@emnapi/core':
++        specifier: 1.11.1
++        version: 1.11.1
++      '@emnapi/runtime':
++        specifier: 1.11.1
++        version: 1.11.1
 +      '@napi-rs/wasm-runtime':
-+        specifier: ^1.0.7
-+        version: 1.1.4(@emnapi/core@1.10.0)(@emnapi/runtime@1.10.0)
++        specifier: ^1.1.6
++        version: 1.2.3(@emnapi/core@1.11.1)(@emnapi/runtime@1.11.1)
 +
 +packages:
 +
-+  '@emnapi/core@1.10.0':
-+    resolution: {integrity: sha512-yq6OkJ4p82CAfPl0u9mQebQHKPJkY7WrIuk205cTYnYe+k2Z8YBh11FrbRG/H6ihirqcacOgl2BIO8oyMQLeXw==}
++  '@emnapi/core@1.11.1':
++    resolution: {integrity: sha512-RSvbQmHzdKzNsLYa/wHrbc3KN4sYLKAdPZxqiM2HATqv/SBk2/ENSHpvXGaLOMcsAyz0poEGqkmmKYG3OWiJEQ==}
 +
-+  '@emnapi/runtime@1.10.0':
-+    resolution: {integrity: sha512-ewvYlk86xUoGI0zQRNq/mC+16R1QeDlKQy21Ki3oSYXNgLb45GV1P6A0M+/s6nyCuNDqe5VpaY84BzXGwVbwFA==}
++  '@emnapi/runtime@1.11.1':
++    resolution: {integrity: sha512-vgj7R3y3Wgx24IQaGPA/R6YFXLHVMOZ0uVEyIQPaWs+rd1AzfEMXlAC22FYwO1XkKR6NPsq7mUandH8oIRdZFw==}
 +
-+  '@emnapi/wasi-threads@1.2.1':
-+    resolution: {integrity: sha512-uTII7OYF+/Mes/MrcIOYp5yOtSMLBWSIoLPpcgwipoiKbli6k322tcoFsxoIIxPDqW01SQGAgko4EzZi2BNv2w==}
++  '@emnapi/wasi-threads@1.2.2':
++    resolution: {integrity: sha512-c95qOXkHdydNKhscBTebqEC1CVAZpyqOfVfBzQ1qgzyl3gfeldUjIggDbIZgDKsHLgnsM+igH7TJ/eAasaVuMA==}
 +
-+  '@napi-rs/wasm-runtime@1.1.4':
-+    resolution: {integrity: sha512-3NQNNgA1YSlJb/kMH1ildASP9HW7/7kYnRI2szWJaofaS1hWmbGI4H+d3+22aGzXXN9IJ+n+GiFVcGipJP18ow==}
++  '@napi-rs/wasm-runtime@1.2.3':
++    resolution: {integrity: sha512-UMduMbqO5s5zF2NkNacMT/yK5Y5QiKvWr2+50bzIIxFDwVJ2h49b+oyjaCGPhJxd2/gC2x39EHv/gHVuu36x2Q==}
++    engines: {node: ^20.19.0 || ^22.13.0 || >=23.5.0}
 +    peerDependencies:
-+      '@emnapi/core': ^1.7.1
-+      '@emnapi/runtime': ^1.7.1
++      '@emnapi/core': ^1.7.1 || ^2.0.0-alpha.4
++      '@emnapi/runtime': ^1.7.1 || ^2.0.0-alpha.4
 +
-+  '@tybys/wasm-util@0.10.1':
-+    resolution: {integrity: sha512-9tTaPJLSiejZKx+Bmog4uSubteqTvFrVrURwkmHixBo0G4seD0zUxp98E1DzUBJxLQ3NPwXrGKDiVjwx/DpPsg==}
++  '@tybys/wasm-util@0.10.3':
++    resolution: {integrity: sha512-F3fo1MYrRJYL3zER0OUOmkutjr1Vp23m7OsSgp7nq4SP6OqX6C/56XFIPAl5bt3zaBRjmW7SGz3u/6LwFpYcOg==}
 +
 +  tslib@2.8.1:
 +    resolution: {integrity: sha512-oJFu94HQb+KVduSUQL7wnpmqnfmLsOA/nAh6b6EH0wCEoK0/mPeXU6c3wKDV83MkOuHPRHtSXKKU99IBazS/2w==}
 +
 +snapshots:
 +
-+  '@emnapi/core@1.10.0':
++  '@emnapi/core@1.11.1':
 +    dependencies:
-+      '@emnapi/wasi-threads': 1.2.1
++      '@emnapi/wasi-threads': 1.2.2
 +      tslib: 2.8.1
 +
-+  '@emnapi/runtime@1.10.0':
++  '@emnapi/runtime@1.11.1':
 +    dependencies:
 +      tslib: 2.8.1
 +
-+  '@emnapi/wasi-threads@1.2.1':
++  '@emnapi/wasi-threads@1.2.2':
 +    dependencies:
 +      tslib: 2.8.1
 +
-+  '@napi-rs/wasm-runtime@1.1.4(@emnapi/core@1.10.0)(@emnapi/runtime@1.10.0)':
++  '@napi-rs/wasm-runtime@1.2.3(@emnapi/core@1.11.1)(@emnapi/runtime@1.11.1)':
 +    dependencies:
-+      '@emnapi/core': 1.10.0
-+      '@emnapi/runtime': 1.10.0
-+      '@tybys/wasm-util': 0.10.1
++      '@emnapi/core': 1.11.1
++      '@emnapi/runtime': 1.11.1
++      '@tybys/wasm-util': 0.10.3
 +
-+  '@tybys/wasm-util@0.10.1':
++  '@tybys/wasm-util@0.10.3':
 +    dependencies:
 +      tslib: 2.8.1
 +
diff --git a/pkgs/by-name/pr/prettier/yarn-4.14-support.patch b/pkgs/by-name/pr/prettier/yarn-4.14-support.patch
deleted file mode 100644
index 879ad1098041..000000000000
--- a/pkgs/by-name/pr/prettier/yarn-4.14-support.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/.yarnrc.yml b/.yarnrc.yml
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -9,4 +9,7 @@ nodeLinker: node-modules
- plugins:
-   - .yarn/plugins/plugin-setup-editor.cjs
- 
--yarnPath: .yarn/releases/yarn-4.12.0.cjs
-+approvedGitRepositories:
-+ - "**"
-+
-+enableScripts: true
-diff --git a/yarn.lock b/yarn.lock
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,6 +2,6 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: 9
-   cacheKey: 10
- 
