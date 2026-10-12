From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 1.10.1 -> 1.11.0
Date: Mon, 12 Oct 2026 18:09:01 +0000
Message-ID: <573299.patch.65f27e0c6fb3@nixpkgs.nixlore.dev>
In-Reply-To: <573299@nixpkgs.nixlore.dev>
References: <573299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573299/commits/65f27e0c6fb397f1e6697e289cebb931221c5efa
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/outline/outline/releases/v1.11.0
---
 pkgs/by-name/ou/outline/missing-hashes.json | 72 +++++++++++++--------
 pkgs/by-name/ou/outline/package.nix         | 23 +------
 pkgs/by-name/ou/outline/yarn-fix.patch      | 19 ------
 3 files changed, 49 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/ou/outline/yarn-fix.patch

diff --git a/pkgs/by-name/ou/outline/missing-hashes.json b/pkgs/by-name/ou/outline/missing-hashes.json
index 00dfb2ddbe03..d9c5738a203a 100644
--- a/pkgs/by-name/ou/outline/missing-hashes.json
+++ b/pkgs/by-name/ou/outline/missing-hashes.json
@@ -115,21 +115,21 @@
   "@oxlint/binding-win32-arm64-msvc@npm:1.81.0": "8070d998bbb9470ad8a65c729a353a7a00d470d4d04e761f6a15a1b84aecb02be5a3aad231aa08b96e720edbf0f5d241554b061ebd9f6e7b1bbe69fb4c367c06",
   "@oxlint/binding-win32-ia32-msvc@npm:1.81.0": "ad6905b544f89de550cacb45857a4d6d0ccb769f0a24b83091ba53189c72531e0d3c9dc6a266a5c89e7368a95193cad9d703315c6f8fc4ccb89e8dfd8f0c711b",
   "@oxlint/binding-win32-x64-msvc@npm:1.81.0": "dd41cbaee3def7a379d950cc48362e7c2b31d68607d1f62af5f7b61450c95bd5d39b0f9e548c5af0d20d7ac81dc2581f2f70a3fc1eaad501af1ba845274e0e61",
-  "@rolldown/binding-android-arm64@npm:1.1.5": "c94d067b3c923a79e59334cbdf0ee6ab67257beb4357619fd6366233fe5e8ef2764b298824209cacc0a42084ded1a76e19c9cf64bd8c7896e38066c2dc586b22",
-  "@rolldown/binding-darwin-arm64@npm:1.1.5": "f397d75fe0a37c4c2f6251002e5d569119b2f5d3e103a65263c58d8c1565952a4f024cafa1847dc57e59a4b0adfca00124660e6bc1782c3f239d0c7f9bb993af",
-  "@rolldown/binding-darwin-x64@npm:1.1.5": "86b35e4c3f66677bf27f7c122cae56620b2f738c4e25790094b6887e0d516f26633583198741269374f516ca9b1a677b1ab2ff5d1ba1af7b422a5c37c4e5c548",
-  "@rolldown/binding-freebsd-x64@npm:1.1.5": "19e082714aa73d5680307895de7252167e65871800a894a727e7e850cc1c88d7b1599305ac971bdf153dcb41b95b50416a84e6acb9c835fc8010e661fccd6db2",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.1.5": "35b3fe1b43bfaff92b83c3c5aee76db332753455594af09b4b03a627517906b63202f8210567f74ab5f48869d48a409910df7f7a3b6177b03a3fa422ace4bc8a",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.1.5": "5a411819a8c20bbdc676eeb21a66a30dff91b9ce8d4331c156a2486e57fe32e9c5fcf72d03b1959f7369dc8d4b149e2702c2f2fe6523b22ec8b9fc705c01854a",
-  "@rolldown/binding-linux-arm64-musl@npm:1.1.5": "28de26f3b6ba526c54384ef22bb693331e76d43ebbc2e73f88c7d0136624864edf94583706f312c48ef5e76036b83f3f571d2289f97f0bd770b850f861048b1a",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.1.5": "e7d6c198de775b576378108ec14360c65891923dbc1e31420914734a726a858821921dd417dc1440d4f0aa348276b3ca497d1899909cc000ee1a5881b7458856",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.1.5": "9cb65cb7523934ef5b97e9db1d10ec65ba3ef854f60e7608977d3c2b724980b102c866e297db1fd3b05b1240aff3c75d4069e85744a45c55e56bc32efed306fe",
-  "@rolldown/binding-linux-x64-gnu@npm:1.1.5": "574709c6466876443986529d4865762ed6624482be96a94dd154a3cfed4ce68c54fecea3498f164046a604593d857a6e0d81f9ac229b3bbe4573ed73b20fb270",
-  "@rolldown/binding-linux-x64-musl@npm:1.1.5": "0d4734e4322eff798037f9e67b05bfa166408ccdde6fb2add24d59ff091a32ec845fb13ff9b9462bb77fcb4d7a791e9a2c8a3ee3e16854d3d642a4ce69e5e805",
-  "@rolldown/binding-openharmony-arm64@npm:1.1.5": "3d6f9691c63f3b1992bb13b92b51925d24a6d6c65b20fb01add210fd1601f407f7d9448523af53430bae70e0f5af38ef8be106f4208b5470daf6e2768961508c",
-  "@rolldown/binding-wasm32-wasi@npm:1.1.5": "df056f3085b7eef23b6476c61e7c81b22eded254d14b388332f57d08df5c834e11cc2ab90c9c506c62d97d3797ee4b7347144d48eb2e8355e9913ae3c3e4fb2e",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.1.5": "d75c654eabc4c79948ed07a539841878763367db4da4ee74c373ad7bcc7abd8fc7923e94905d690e42edb1a12c7cdee15262bad31510e87e46798251234b3751",
-  "@rolldown/binding-win32-x64-msvc@npm:1.1.5": "95fe450d126ce37235b184d6724b9d39bca9525b8aa1bdf8732e1f42781177b55eeaf92cc507dda9af54f89fcb1697059feda9a407b4903688bb6b6065028796",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.12": "b1391173332a7847efe3fdc556f242b9ee7a627b47c0f03953a6a79a137cfe1cb94ec11dfdc3d366151768bc2d9eb4ff1c9db3b328112c94499b5764bc949527",
+  "@rolldown/binding-android-arm64@npm:1.2.12": "30b6b5898aaeebf8a81feeb56dad515bebe23be6a3e1ffe563480bd10982c1ccef84ab39d4535bc1c16554000e172ba75be5e6cf7a66f6d6d91bbc1598735a26",
+  "@rolldown/binding-darwin-arm64@npm:1.2.12": "cd8b268a0fc369ae588034f2d7572bbbe7a9c1ac155e3129110333f225b19818cd5561f0ba33c3b0dfe93ef0bd7cf71bea612b4074d39532d30de73f9e3492f4",
+  "@rolldown/binding-darwin-x64@npm:1.2.12": "ecc7584b9da0010cb130e10222ea739eec1b25eb6ab0ea90c900a7a84c96af9ae2828273546bd15bd30c753db17b5aad6f9be57be532975af5a2ce3a736be5dd",
+  "@rolldown/binding-freebsd-x64@npm:1.2.12": "a82a8e176e91feee76d06d15a86b9faf35b7ad783fe1127ec24df4a82d4ad18685c466c2829c64b4ae901cf173cab0670d3d76e37e8abbd4eb3b2a3dee78f612",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.12": "5ff02a5a404a7e5d14eee7e7647f899fc4b98f7d8a865fc60d4df9045d0dabe0e87dcb9a9e4ecf042651fa711c164e6b001138b5eeafee05b715915a7132cfa9",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.12": "9bbd29f121852f19a57c3722c18941114dc4a8828dc7fa6be5e2acfed21e0d4f6fba8107ef40e9a71cbdba486c5c05dd918da690fb12dbc2bfa1b02685179369",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.12": "458dd37f0990d5bfcdb2cd2e0bb246543e04396c5b1354229e293c4376cd93c6f707588c58f818d9d7e7908146c9557cb0c1a3eeb9d60bf18b11789ec383929e",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.12": "2a5093d6cb691147d66f9f184113f32407f2829e946b3023f26a3957581346317677d21d5ae00a6b265891100cfbe8f0cbc9af7ef56d451de265a5fe8d3a5c1f",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.12": "e0383702a9dff18cd1d40953182f59459849d230287a9b21ea34afc51f32f83e5b7539ca7b84b69c996ee5fa04a9fa111a77f3eaace48337713cffec1d71adf8",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.12": "0232638ad9a170e2fbbfdb4663714028fd4fde7b124a2d0e70afddcea14636e0126d88e001001dc1a244c369b2f5b1e3b41447b364070d9cff786cac9dd3b35a",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.12": "81450d6a6675f21dbc2ffab22c25648d0fb69258d5868b42243f96b5ebb90dc6a554aa51bc1616adf286d80ec45d727e959511a8297a5ef5f989036fb10de599",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.12": "01052b1f60eab80a390f5498b24220f4734bfba01a663c8812410f66e360530911dcea1060c424d3fd67350ddd4d783ade5711598d519c91393a354344d79cd9",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.12": "7f9c2c8a534927ee6c4fa1004980f436c8d99a21206bf17e9e9da1a7b3411b4a0dc15ac1c4c180ac32d59bb897858be443f94d0d18cd3e6f5cf87b3981caab52",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.12": "fe721630c83e5ad5ad4edeef2b72abb0752bcf8f25c1f86ce16721061bfcc2ff863cfde293af8942edc5caff0d5d268198ca05dd372b863674136c6291734b6b",
   "@rollup/rollup-android-arm-eabi@npm:4.60.4": "713883389421bcaea56b37c79e624da343aeaa28812de226542407bb1e62c3593c24b0b94ee2fa74893963b124b1d6a6eac4b10bbd54c1736923dc67a953b3de",
   "@rollup/rollup-android-arm64@npm:4.60.4": "04117967684c227a7d764e13f85c66093619ff8a800a2004138a258cbfeb4748db8bc477496e0c9421c1cbb1ad5ca92e2665a143c6cdba33502aa59cd2c04ffe",
   "@rollup/rollup-darwin-arm64@npm:4.60.4": "3e7fe7279af3981c4e9b5cc4ca3099ff403545a1b63e2e66c2f5fae400fdd05c82ec430d087c0f444b59fb56a23a5ac3b802129d99c9e13be4a299aa8d2cf538",
@@ -167,15 +167,35 @@
   "@swc/core-win32-arm64-msvc@npm:1.15.32": "f6131b9febc842f2a5038243393276a26d63d23a93a0ce1f920faf965cb4a64aa3f3b94f6e125fbc30d281841f665164229b75ba0ed749a83985f3e919ef7448",
   "@swc/core-win32-ia32-msvc@npm:1.15.32": "2e3a1c33146f2f4cec08ca2441a73b595e095d48e2bf32fb0a44abad86bfd20821e4042def8698b97851c7ac3e4b305ca7ecd85cd618b9322a71c6f970aa02de",
   "@swc/core-win32-x64-msvc@npm:1.15.32": "85d5327307e3011d8d63bc5518fae84ff4825d191a25ccab580791ef2f128670e8b147735e1f1e2c0e98e46bdbbc9f9b3de758f0fbe824efcb6f6f0d70a35e06",
-  "lightningcss-android-arm64@npm:1.32.0": "1cb326ad39dcb02cf9f45025c167b6900e3a04b08f5149d3c5ee26054b00d08db3736fb69183a6c3ed1cb32dddd148608c784b6631b4777623f7dd0c032c392d",
-  "lightningcss-darwin-arm64@npm:1.32.0": "da954d0c215d0e95f15a92c8717f871017586e1332b98fd40e96196571d2fd3d51a727dc530768afee9f6a04da210510740574dd0c8dbf2ecced79e5996f1a06",
-  "lightningcss-darwin-x64@npm:1.32.0": "b1d298c9173f839e8447d1917ed8bc5ab098ed0fc4e4b419d36ac5afe8b27bf21cb47d00a35c3d2edadcac598086e9b4f26c992a809d79f9681d6865a230d79e",
-  "lightningcss-freebsd-x64@npm:1.32.0": "0eb59f6acf2fcdc944c921b0ac2a16ee803452b9438f573ad6bc41be00040b791ed698698ed5c06f98ef43a6fed0a54987ba3a88da204de9978db2fca96a4a65",
-  "lightningcss-linux-arm-gnueabihf@npm:1.32.0": "7d1ea43986d2370a90cefc920dac3e041e0d19445cc4fdaf244644b57b6937588d7c3a464c31440617231f55a6dad79744cf707912e05f3b46a1694abb5b4e00",
-  "lightningcss-linux-arm64-gnu@npm:1.32.0": "f01ede75f41480a164d18338fa46d9fccdb4a821717174ce848ff8b2aa4badba4f1d331deb3ebec3ee2f0eb95bfa2e35f54877f371427b04e6f36a4783aa1414",
-  "lightningcss-linux-arm64-musl@npm:1.32.0": "38d373f99768f1c5ab6a9c87e1c0ec45eccdb3fe4d216dd5cd06629648c4b0689570ad4e89285d490662cde1790cd36e6b3d176c14e5e31f6869c604aa2df820",
-  "lightningcss-linux-x64-gnu@npm:1.32.0": "0a1433d46a4a010f87b615c3fa43725a456bae259858a2c927899cbf93074f0ae40f49901bf6af6daa30a4d169c86f594f6341fd775bf7b59293b8d7947b81c5",
-  "lightningcss-linux-x64-musl@npm:1.32.0": "a6f48ccc30a73d30563c7b61856d1fd6a8812ce62b1bee797f227e06612df70aab4ccd1908552952f77ca7ff2a51019f62d14ae5310ca67311635eeec55d3a9e",
-  "lightningcss-win32-arm64-msvc@npm:1.32.0": "a919be7fb298c1102bccf18b6f83d54946adfac70ab2ac9c95e4ae38ded76d8f530215b0bcda4d38df4ffc40a70abe3afd91d01d35fd122e7d119ed0e46972d0",
-  "lightningcss-win32-x64-msvc@npm:1.32.0": "5b8d3431aadbdc40a0a7eae32f2415e4f28b547af1a1cd5b35a35d67f772a89492c7fa03e9fc88ce804b14f5f88e412e49fff40d1b0aad67177de815c434207e"
+  "@typescript/typescript-aix-ppc64@npm:7.0.2": "6135266f6e9c5928a8efd220b2ec972ecd6fa8c771dea432d2b8ffcec606aedd57b949db98ccb2a216e3fb87d4c6d42fd449258e0ee4cbda3d5994c69c5e84d2",
+  "@typescript/typescript-darwin-arm64@npm:7.0.2": "c859259821baf9d7a8c1811bc1d0c0cb67b0d7fa9f99f1a3b50aa0e656a2df35c6142f77a9d2b1cd200874fd33bc3bf7ffb5cb5491d57be8e0522319ee3453f8",
+  "@typescript/typescript-darwin-x64@npm:7.0.2": "4c689effd4a83b881b993903901f58d13aded3c61b2a9b6a0f8f591eeab595dbfab82930b1b2af3b1595829ead0e86c9278ea7b7f8fad47c8c76dd6b0e7fec4c",
+  "@typescript/typescript-freebsd-arm64@npm:7.0.2": "3339e5cbf127f689cdd977133f903e9549afbf1c85fd12d2b61944bc8cb9cca2c18f45070066476273cb8af992591e340e9b661cbbe62c5bd4882615c2a62892",
+  "@typescript/typescript-freebsd-x64@npm:7.0.2": "52b1180545def7206ac4a944b3a4bf38809b22b3816e9b0f553e87a4ecbf8e61a6039bb6bcc3a353ad0c16f90195e7ff86f25874ada409dcbbf4c4a587e40c2d",
+  "@typescript/typescript-linux-arm64@npm:7.0.2": "b3873b9c64ff950230eb1d087eb2f46f7102cbf0f483b5280cb76221626833a1065e4e4dfdd99777151d03c0abde157fde73b605829343a022f3fcc6862490dc",
+  "@typescript/typescript-linux-arm@npm:7.0.2": "ff6a5f61931a97dd4555c2055001c4720cd0c44e3f102ecb79998799cdf156f39884c87f096036c7a57a09a132b4b545b3830c0ca952292661170a7c10c7ae73",
+  "@typescript/typescript-linux-loong64@npm:7.0.2": "7cdf90b48bf0792e6cd6f9c151bbfd1963980e50f20e73f75c27fa210ba8de65c8b69092b1dd4c6db5d86396cbe8fb5473ca2986ad45be0afc42e7dc863e5ac6",
+  "@typescript/typescript-linux-mips64el@npm:7.0.2": "6c669e865878a186249631ac720126ea9a71637170cf14cf6d0aef3dfa0f496cdf8fc1a71db1ed24064b1aa612e9b902c64e53689995a0671e6b6146cc68d156",
+  "@typescript/typescript-linux-ppc64@npm:7.0.2": "702ac3a57ed2e9932185b2b6a3aaeb12d50152d78b453ced55f936d442d9fd7669a5c8a81c76b44ec60201f96533aa38ad2ca80f70ea8b3e6dcbc5cc4a200208",
+  "@typescript/typescript-linux-riscv64@npm:7.0.2": "ea92265112cf9320f09fcaef847c8612421cc0a907b50bbc8aa928de1a6306cdf7f4d0c1426c3e475923c99f490dc4469042b2edab3c2eff3afef8c14456650d",
+  "@typescript/typescript-linux-s390x@npm:7.0.2": "dc6b678125ee4c1b81a91c64076490ec985b84e9dde9c017fbc50ec34808aefe45bf90e04c57bf9d0146ea453d71cd1543ac7c47f7a7ef77635758317d0b2173",
+  "@typescript/typescript-linux-x64@npm:7.0.2": "93d1142b9099dce38f9f2b25a7c4800289c72699e93e695aba5a6923f3661720b336cdd437f4cb3d49324226b7288c606f24f32a85c8e4be5f97c523f5b27b0a",
+  "@typescript/typescript-netbsd-arm64@npm:7.0.2": "b3274f1c526a20f4436b0f1167dc0e60dac5606f31491429c61439519a3f6a68fcee3a3f7f26f2fafb6557d918af75795b37d2fb6ede7b857bab772eb529140d",
+  "@typescript/typescript-netbsd-x64@npm:7.0.2": "d3c15af4176791e21927d35afe4935c8a98d21509db7ecb4dd7769a02c2f983500ef6d0f1646ad614a59a748269d517604af98cbd7c3c0450bb57a12cccd7270",
+  "@typescript/typescript-openbsd-arm64@npm:7.0.2": "09feda2dcbe2e3f9d31f2e98b09477158da1bb9509fe42dda2ce0b12a33b43bd31bb0caee24c6bde4c735c9d33662bcf65593ee762a2a5fee225798b5d674692",
+  "@typescript/typescript-openbsd-x64@npm:7.0.2": "e29ffc0538c2843b1e731b90626b5d2855345627fbb6b2ad7ee40b8f88ed1df6f91b03cf5c227645c4fc35a18fb6ff1612de98a9b449da25042f66478e671875",
+  "@typescript/typescript-sunos-x64@npm:7.0.2": "1647e487c452504c646c01e9e4a504e41c180bc09c9af7ccd2a6db23b6fedad436861de2681674793baccbbfc8970dccc85fce59a4da3d802dd67966774fc188",
+  "@typescript/typescript-win32-arm64@npm:7.0.2": "26cf8934a58378a2e8467914407f2d06028ca0e211bd68403994f9b27353439d8b0935ebeb7b9a03d8768a64e444285f87756a77ce72211efeecf5239af52bc5",
+  "@typescript/typescript-win32-x64@npm:7.0.2": "7f8408c4b3a58a2ef8851103c0575b97654e34c5aa0658e32be5584030f395f8a8e8a7fa87eb3afe2c794a01a0eb2e77db743c6025af57ed2915605b8e0a7c82",
+  "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
+  "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
+  "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
+  "lightningcss-freebsd-x64@npm:1.33.0": "05001395776e994ea1254dcc2613f06b44458ba33769e3a1679a0f577e43632af378cc1582f3bd1cb36e480d237066a371bc04233d6c84f8e2fe9979ab4a4032",
+  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "d0f6d993846992cf6db80f2992d0b89ffddd65a8260bbe6a1534bde28510bcfa214e8831df9ccfef5ede006a6368de1649e1d96a3e122169286647b704e08f5f",
+  "lightningcss-linux-arm64-gnu@npm:1.33.0": "278a5c553e15ed7645d3e83a3b1515060e98a8742b7008af28d610d6495a09368e73ed8b90bcb537b37249bfc2446ef5b9614b3626222f25153c538909488548",
+  "lightningcss-linux-arm64-musl@npm:1.33.0": "7aa2a2ef42e8c713e6e8eb947bf64d5272c6fdbfca7b4eb3adde555357652be27cc0d84d6fef6266543c2d303943a4c4472679d1e258458119b159f0ca868ffe",
+  "lightningcss-linux-x64-gnu@npm:1.33.0": "fa57a09af3340dc5f11fdbff820fbb7b08e306e69350a500b523c88f54c1e3a40b3785fed6043d69e2e18bacd4b72410518c9b817ee987c704a80851d9201e45",
+  "lightningcss-linux-x64-musl@npm:1.33.0": "4b0cad846f8fbe4ec321a45ef9c0d02cf4277980ac34dcfc7b422b34381e7cb11512819401b01bf029d10aa0fb8a35906ce850ba38d9f43605917ccc9b0b5d4a",
+  "lightningcss-win32-arm64-msvc@npm:1.33.0": "5e4b58d7a41fe3c37ce2af7b1a95c3722a6064a84fb6286ba2cf1106651223403b5a5863ecd3eb8fb9732480e612e30d786b859329391b0197dffc88ca18c953",
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4"
 }
diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 7e879c73d846..45bf7146601e 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  substitute,
   makeWrapper,
   nodejs,
   nixosTests,
@@ -11,29 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "outline";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xFNWxsNrihrcdFqrl1I9RYuIlHufoFtl8IFJhquhJfI=";
-
-    # Remove after upstream updates to Yarn 4.15
-    # https://github.com/outline/outline/blob/main/package.json#L393
-    postFetch = ''
-      cd $out
-      patch -p1 < ${
-        (substitute {
-          src = ./yarn-fix.patch;
-          substitutions = [
-            "--replace-fail"
-            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-            yarn-berry_4.lockfileVersion
-          ];
-        })
-      }
-    '';
+    hash = "sha256-CMjgYl1RL9N1P/xCM0/yVAU280pOF2S+4b+xfv4/2WU=";
   };
 
   missingHashes = ./missing-hashes.json;
@@ -46,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-rgqRRWZdy938rPuTV+E1pWfJ6O1w6Z3F84qlGUZgorM=";
+    hash = "sha256-d36+pdV/hq4YVWCNXWqWaoltQnTQm4NfrJIjtYTill4=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/ou/outline/yarn-fix.patch b/pkgs/by-name/ou/outline/yarn-fix.patch
deleted file mode 100644
index 8b3c2f8d3303..000000000000
--- a/pkgs/by-name/ou/outline/yarn-fix.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -13,3 +13,6 @@ npmAuditIgnoreAdvisories:
-   - "1113517" # GHSA-mw96-cpmx-2vgc rollup <2.80.0 path traversal (workbox-build, build-time)
-   - "1113686" # GHSA-5c6j-r48x-rmvq serialize-javascript RCE (@rollup/plugin-terser, build-time)
-   - "1124334" # GHSA-mh99-v99m-4gvg brace-expansion DoS is a false positive
-+
-+approvedGitRepositories:
-+  - "**"
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,6 +2,6 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
-   cacheKey: 10c0
- 
