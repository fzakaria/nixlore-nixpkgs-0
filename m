From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkwarden: 2.13.5 -> 2.14.0
Date: Fri, 27 Mar 2026 18:00:01 +0000
Message-ID: <504177.patch.da49b27cb296@nixpkgs.nixlore.dev>
In-Reply-To: <504177@nixpkgs.nixlore.dev>
References: <504177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504177/commits/da49b27cb29669d4fa4608d5e81dfe5d22d0120b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46a07b5d5ee26fb121b692dad6b8c9d117c6df2b)
---
 nixos/tests/web-apps/linkwarden.nix           |  1 +
 .../by-name/li/linkwarden/missing-hashes.json | 97 +++++++++++++++----
 pkgs/by-name/li/linkwarden/package.nix        |  8 +-
 3 files changed, 83 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/web-apps/linkwarden.nix b/nixos/tests/web-apps/linkwarden.nix
index 153c7e437599..573b5de1b360 100644
--- a/nixos/tests/web-apps/linkwarden.nix
+++ b/nixos/tests/web-apps/linkwarden.nix
@@ -23,6 +23,7 @@
         };
         environment = {
           NEXTAUTH_URL = "http://localhost:3000/api/v1/auth";
+          ALLOW_PRIVATE_NETWORK_ACCESS = "true"; # otherwise we cannot archive localhost
         };
       };
 
diff --git a/pkgs/by-name/li/linkwarden/missing-hashes.json b/pkgs/by-name/li/linkwarden/missing-hashes.json
index 3e4bcae492a5..e8365e2e9caf 100644
--- a/pkgs/by-name/li/linkwarden/missing-hashes.json
+++ b/pkgs/by-name/li/linkwarden/missing-hashes.json
@@ -1,29 +1,55 @@
 {
   "@esbuild/aix-ppc64@npm:0.25.2": "e25252d47d27d5e15a09ba7e7e906fe35d90a363e1eec7bc1e054c066bea6f89364139385008f78e8b4523ebaecb1f7a678213c8fcc2cd0309d539bbc455fd05",
+  "@esbuild/aix-ppc64@npm:0.27.2": "78d13201fd4d048d19955fc510db508b14b5fc1a38f4ea506469eac65db770c65fc3727df15b087778178fc8e3304df88559a7441d227451efd8a0b1a688a729",
   "@esbuild/android-arm64@npm:0.25.2": "b387ab30ec70902c81ca1231a7838ccc993ad8dff9561a5ec7d7d4e5f03426153d42e496985a02539bce55f6d1048156f36e24a29f61fa5fd8e0587f62696703",
+  "@esbuild/android-arm64@npm:0.27.2": "e8aded79b2f1f8841c082396f7476bee51c056ed468e438fe2ee00b6b73e96acd640d0b8d0cc13e63c972898f6cdd275483c36c562d4186f0efc01881672b08a",
   "@esbuild/android-arm@npm:0.25.2": "8e7efb22407ad9a985ff5a09dc0d2b895126c6ccca470db671ca0a3e3026f79666af20ce5d296311f5d056e95ca71e743feeae526f94dcaacb5a6969f9963283",
+  "@esbuild/android-arm@npm:0.27.2": "ac673502cf6672dabb4b82a26bb3cc120402acba1b87a92481c0a37c8fa06847fd16503714bb227f6351d836f6f60c644ab50fda95c896d8eeb3e5ec3af96226",
   "@esbuild/android-x64@npm:0.25.2": "66256eee6168c2f903c45c82863f1377f525dc7de0fc902fca412a44d0abbb8a25761fb9e10c8663b25b0f816d86b7e353d2b77ab39eae95234333f9d233ddc4",
+  "@esbuild/android-x64@npm:0.27.2": "dcf5c84443645af089e3b82421097c0288a4bdebabf231449ddd66e1b48952e5af975bd26954a50be0441605b91cfe779ca2192bc4b02b7b19192a2a86f912f1",
   "@esbuild/darwin-arm64@npm:0.25.2": "36a568a779000133d077e2272181232f52939c3e0b0b986ad3f3fd6ab29628c148e88cd857f6de41a16e22e6a252bb16680f91c00c7d813690fa9bc060f58386",
+  "@esbuild/darwin-arm64@npm:0.27.2": "cf08b03672941acbea8b509db79a7cb9cf8c81b563c75414c87b8c8442cb1178063eaa14b7cd1ae6cae95dba7e1de9343b721a6d19523a5f21c3d1367e3688b7",
   "@esbuild/darwin-x64@npm:0.25.2": "b761a20f8db7bf0499f6cba51c72104e733d9186d6f34a7f5e4590c02ecc2f9b84cd02c4e7bd3dade4156b7f92015cdbddc516dd1e4859233e3155cb0fecda58",
+  "@esbuild/darwin-x64@npm:0.27.2": "5d3207cf85674b01a817c43064525e39b215802a9ecf352d15e92e926c3e549d95b30e127c2d3f8196ac9472ecca87a861d9f270221ee55884c7a6d0aa636fe1",
   "@esbuild/freebsd-arm64@npm:0.25.2": "8f869d6200dba388ac4c008c7a5b6522f44797370a12f94fd19e37b6cd76bdbdf48d0fa893b5ce200a538a151281e9f71e985f82ec8b8c96f16075e45266c718",
+  "@esbuild/freebsd-arm64@npm:0.27.2": "45f475fc6ab2f4760155ca2b50c4cf0ea8aef2bfad3ba4548f4547898d3cc785dcfc2ea58a190be3c20c715c771d1d694a9eb6ef5fb6b72d93b6abc94f366b98",
   "@esbuild/freebsd-x64@npm:0.25.2": "6cdfb6c6d6f6ead324a9ee75ab1068305672207cf1d3189bcf5599ec158e0eb07d74ff63597e389777163b4399da1cc6164b918a7ea9e798e7fd45eee6aad9bb",
+  "@esbuild/freebsd-x64@npm:0.27.2": "7fb62475cb9cdf54d22f2fa984ef57f891d05f366143227efd1d28d507a3b1f2c723239b3e22b3ac418467e6284a08eaf6dcf0bfd2a0f1bea06d0ac73c2aa8de",
   "@esbuild/linux-arm64@npm:0.25.2": "a0d51ec6e91e97461916eb6c25b12a8ea6b58ec2f3d91199c0c3f02ec569e98ff1389700250d4664d8394d3d5b5a051d695b34bfe77ab4a12985dfc18f315b73",
+  "@esbuild/linux-arm64@npm:0.27.2": "89b8e94e2f4e7cf564623bb6b1d2e9ab218c6d4cafed93778fb797b552d3495f08c99e49d9a2573823bc62660353ce4b4cf17a2828359a3437a9caf8da99673b",
   "@esbuild/linux-arm@npm:0.25.2": "5a4cf4045a2a5949dc8875dbad9a82fde7333d3f59b66d8cb614b34b76a7fb715a8d74e41f0788104bcef0436108ca548d71a543f582073e0458e20370dbb802",
+  "@esbuild/linux-arm@npm:0.27.2": "fd7c845a5ee2073ef6c5bc9d914844b48b82006ebf00f5acb98a43f600ee83fda578034ed8eb6f7f462ed4e3ecd8b7c6570a78bb708ee7eb10b93751ab879ad6",
   "@esbuild/linux-ia32@npm:0.25.2": "535c1755ed95a47b05b865361d2efbef3490f05815743c0d2372f55a2e14f0cc1d5ed6e5dd6f91c7aea871ea2f64cea021eea6e714027148489c54edc6e2b19f",
+  "@esbuild/linux-ia32@npm:0.27.2": "23f67cfbab67aa860d7afa842e29fa75eb16af8577a811c54263fc3a276c05e468d532bcdb118d174624ed76a9e133d2520567937d4ed646caf9dd19aadbae15",
   "@esbuild/linux-loong64@npm:0.25.2": "8ff82f5cdd7a9490dfb3be64c990841d2a8e1a0ce83d76fa8d5e9b0ba7aa91ca725f338ff43b4d69a18744905f1730adf87a7f8359ae839030663e0bbe2807e2",
+  "@esbuild/linux-loong64@npm:0.27.2": "b37e531c91346c7b5d31ce6664a334c391a27c3c9fb282136abf232111575387e9d066abf27f29436afc913270a8e2c2b09c1210fbf87e70f1028685d94ec4de",
   "@esbuild/linux-mips64el@npm:0.25.2": "382520bf655329d04f65e041f9bf774d11a2232bdf5125934732db915c179b1172ec3429722d9f02f46ee5bad7b70372872bfd003d7c1cc5ec95b7ca6ec8a983",
+  "@esbuild/linux-mips64el@npm:0.27.2": "8b48a6c7dc8f16147c1087b56710685f3b89279498caab6b63cad3db9402308adf633111d773cfe31756d41fe46e895f2c1ece0fc1ed484ab02e92c28357f0c6",
   "@esbuild/linux-ppc64@npm:0.25.2": "c5736195867e9c441cabd0a2cbaa62f91c4e4963ed7490018d09a932d549e1d281411ddf9dbd4a4b68f0c0298c1321ba15fd4e493cdc3dea3e14b7a6207b12f8",
+  "@esbuild/linux-ppc64@npm:0.27.2": "4f207f87bfc1253974e00d3cf27316d3e93b7e51fde46ed618367e62f2875dffd66812acb85e8d2949dffc73eed7b3939a42bb93f40ec8fca4a6988173709dab",
   "@esbuild/linux-riscv64@npm:0.25.2": "c72879775daded232fb2e36a6fe26058ec1ccd1f5dd6a76b4e8da700c6dd20cb15b684bce34569cadd41f25a0a53bd2037994279856bb3148f8c16055adcaf68",
+  "@esbuild/linux-riscv64@npm:0.27.2": "837a0aa03e82a1b853632d153515d68035e57b39ccf730a778311c04e3429aa80f001d990392519a641945501f6ab3af331481eb4551e99718e7cd2ba5862089",
   "@esbuild/linux-s390x@npm:0.25.2": "d8810561312c4c7705f3c580ef8cd38e2768feb19ebf2899595a227f59dfb6ca35182f8ad7ca65d503cc5d9c688fe742002243387aa09b98b8c32aabc522ac4e",
+  "@esbuild/linux-s390x@npm:0.27.2": "426a4b9d9d4c58d61031a412c64c8cfb0db0e38da3cf4dade253c45a46dc539dccee24700e965e66c7c397a65fef765fc43bdc6b3f46d6bc6f289f79c4b6d7d5",
   "@esbuild/linux-x64@npm:0.25.2": "32c8a5f7d0640655ebf60f379ee2b037fe83f3f0edad911a9098505e6ac589c5f2873ff441017183626a19d334e3bb59f58411f2d5474eb7222917575593abea",
+  "@esbuild/linux-x64@npm:0.27.2": "febde9f6908220698cf72947534eca590c2b5ce8b0c9bc6170649c5f64f7f93808bb9be2caabd7c63068dc68e218741f27a17ffb8826d87fb487a0639888b90f",
   "@esbuild/netbsd-arm64@npm:0.25.2": "0b7f77ec46163feac839b17b94e7db87edf61441bd9a67115722bf72781021c8220576a2e2c70bbca45b89a1e69a6b132f5489b59e84241b197272c1ee080304",
+  "@esbuild/netbsd-arm64@npm:0.27.2": "1f69c833bfc5d1d7c58f52fca35637df1686a5bff5c15af900c165b2561a809d805201dc8de712fa73c69205e96a078096cd00b00e9ca8fb5cd8741e4ec943b8",
   "@esbuild/netbsd-x64@npm:0.25.2": "6d6686f5d2eb79b042bd4f38dc95e73a8e290a057be1b6afc42867830c9cf2313600b4fd53287f2f418c9f454bf5df02154b16dcfbfc33a6eb2ce9722a4eecc1",
+  "@esbuild/netbsd-x64@npm:0.27.2": "29c9cbd018788521145d719013020dfbf744185eaeaff845f0fc925c67630c66743b03486a2531493f79482d2315e910a27a31f89a791e0a9589e04d86d295d7",
   "@esbuild/openbsd-arm64@npm:0.25.2": "8a08c16440c6389623bbacb717412635aff61a1552c917e707d71da1dc92c618eea9a9aa1606a4a4f322216f100ede658523baec2e82b1f11b4efd523d491173",
+  "@esbuild/openbsd-arm64@npm:0.27.2": "dccfe8ca6c0d648a26a626b5a4caf3325fed90d7ae343db2a86be9af2479391518c02d54470c2690aec23af1359debe7fbf125d979b5ea891a63fe4b206c2d6f",
   "@esbuild/openbsd-x64@npm:0.25.2": "43baf3248bb460e169cb1b5f26f5eb720088fa0d467c77f4f72c6cfa8e6d7b7794c52ed5e4a9a2113db53313c5fec86e352c94939abf601ab22d5e6e9addc4e5",
+  "@esbuild/openbsd-x64@npm:0.27.2": "0bc581af266608ba01c530ec1fe2b475630dbd56538562f8b1748f7044727bd08d0784afa9aee8aa0a2afe843bb0b47572b4c6babb2a9953808d37263d730be1",
+  "@esbuild/openharmony-arm64@npm:0.27.2": "1f04a6d690bd2ef231801b0c46b40359b4d4451409cf46a865613f3942835e7633286c328c31f3a10065491f314e6c7c47d7a8f79c1a1ec25f59ff46f5765c6f",
   "@esbuild/sunos-x64@npm:0.25.2": "0babbb99d3bc3ed818b2b01fbf65ebbf5930defb850e5a5a94a3ba5fc7bc2463d561c07af0d3ac6d6d0197c86682750ceb47abf7d293dd3222b1bd33da9f8aa5",
+  "@esbuild/sunos-x64@npm:0.27.2": "9543db0acc86a762f9fd708a3226ebc45a1625885532d153928b9d2b0de90b6d78db0f9b77261d345b95c1ba7282ff3ab0fa37932c2dcd9b1c2b7da7cf39cd76",
   "@esbuild/win32-arm64@npm:0.25.2": "205aab6fc7b0ca7ee992cd24d73550110c1f79dc2ca724384bb52aa95111248df022375cd648314bd7eeb42083d576c55572f3d39d4ddcd82fc7372f1e7688b0",
+  "@esbuild/win32-arm64@npm:0.27.2": "2bfe0fef3ace4a5b0f7647168ae21eda9344a8bef4924d60d1ca781b59eb1f7fef0858aef6e2fb8c185638117bfb7dc18c55a700db57799955c8f655eaaf1f44",
   "@esbuild/win32-ia32@npm:0.25.2": "aa38c0e082e3111e84929a64638cce1c3e1114218726e41c99bf239f2c05be94fb6fe1083366aa342bbd8e75fd449a6a3bcae9b6b3b84066a3a3882dcbaa0090",
+  "@esbuild/win32-ia32@npm:0.27.2": "c510d04bc11f11b7bd6bbf0ea28e2ba484e6232b7655b5cc8ccf8276ef7da760d54a79eaef87a1a40a81632a5ec4a9f7bb08f63920e5d145c8a893ae76d93094",
   "@esbuild/win32-x64@npm:0.25.2": "2f2d147c610a3c3ab0f0f97132e4421464d3d38b835d989e8c324b7397e2592cd05485ec1998ae352f06d3191dd1d71c24f94f63f7c70cd8ea8a4c85441502a9",
+  "@esbuild/win32-x64@npm:0.27.2": "d11933a70f9c908e3cd7202071dc23a9dea8afa58a4c2e22a3beab3516d0898345a5ebb2af47ffb2cc7f5d2a6d788ed4681fa7f37e121f1605149f124d632c67",
   "@img/sharp-darwin-arm64@npm:0.34.5": "3298dfb02234e120d45476559f638b2843c13c1efe29559926ce91d7e2245fec4625e098b322a960b3c8cc8e682d4030934a12b3e21108be79c0e67b8e9cf688",
   "@img/sharp-darwin-x64@npm:0.34.5": "fe4beb8013145491ed1f15eb58769d78c2cfaafcf76ee1acef25d27b27cad7dd1ea5f6cbd7dce2e55b9a4dd2d9cbc49cd02bf985e190c7b70406d40cc9807cbe",
   "@img/sharp-libvips-darwin-arm64@npm:1.2.4": "7e2ad47b07dbf3966f706a2bc97f06422c0c07c8604cad25ea52426bc2f579cf9dffed90d5ef562f42dc48c5e8ba97cdc3ce7ce51c53e83a647222b7a2007b45",
@@ -48,33 +74,66 @@
   "@img/sharp-win32-arm64@npm:0.34.5": "887f699f440e8474f4680913ee06e8c7f9fe8f5500e8ef8310fd29594a1539c567c111043f643934c09089e6024785c153c40ea3a1401a6e6659b23058af68f2",
   "@img/sharp-win32-ia32@npm:0.34.5": "1723fb245d946cb095e7337b17fef23d1f4903f2a4823a75d8eb489d738e18a19a2adfcefdb98a7d1b1b5ecc296c0b74858cd5d6f8af19895baa9b098b2bbd66",
   "@img/sharp-win32-x64@npm:0.34.5": "2cc1c74b6749d79155752cf689410b22a3506f78e53090f880daf5c638a0cfd0e56f32fb8676c7c2c3c9b1c2811a70f08d95337deee2ff03c0af9272488300c2",
-  "@next/swc-darwin-arm64@npm:14.2.33": "c54162c34327aa6832de93963a85ee62b5afab1633c16b8dd3864c2656a9bba8588ed1291447f63071bacf28513e8510ad34ddbb3cf3cb05d2192d095de8e1b3",
-  "@next/swc-darwin-x64@npm:14.2.33": "c7b930da25ab151ab09718308b497017c9955334195d926b8d9189c7819a7eaa13f4bf91307349553cfa76901d668094f2c5c767ac8140e56ab24374005abdc5",
-  "@next/swc-linux-arm64-gnu@npm:14.2.33": "57051e605d8f4e6a2c97312efcb4f008e250bc0ce34b715e4381308da4519053f122509ad2bbdad29a045327cd92755160a38c5466de2be8c858641e576e9c29",
-  "@next/swc-linux-arm64-musl@npm:14.2.33": "7dbe893c96daf03c7e3de9698cb3d02cad82365a45a1500a3e66d978d6c0fd35097d35070388de4b90444b2d20c3ae209e433ca33549d0e376bb08489c1f7f3b",
-  "@next/swc-linux-x64-gnu@npm:14.2.33": "e0e16c81f21a357c24d735f73a83f9be9dbf9acb129b16afaf0c4e1500ed7d023d958c226d31bd01180e2bf48a6e2608cd107f442ef7b58ddf9fd0cbe8bed185",
-  "@next/swc-linux-x64-musl@npm:14.2.33": "20a0bff6635840463ffa2bf1653b83b789b45553395d26568beb255ec7bf8af617d1bf53d8513ed53b88f37b23c132af18351a045d56a73e641759584a801ec8",
-  "@next/swc-win32-arm64-msvc@npm:14.2.33": "f4b5a0a49a1b8e28697cde7f48ecb9832931cb3d3cf4ca5721847214c82752723edb5a01fde9f33ebbe20e6bf0592978b4c81763c4fd80875207d79c51405ec5",
-  "@next/swc-win32-ia32-msvc@npm:14.2.33": "6f027cd1670e194c4f75e34aeec0952e812d2aa60a81b85441d2f79184d0b44cffebb7096e22f39f3cfdcb50cc00414f8bc8984efeddbde920d4fd597e000beb",
-  "@next/swc-win32-x64-msvc@npm:14.2.33": "7efab66f71299f999f313dfb95ec5b1f2fe80c9f8604cfd0f42d255b71b2e4c9ac6236e3386b564061a8ed38f3f2beacb72a58f910da8064a39bde28a406469d",
+  "@next/swc-darwin-arm64@npm:15.3.5": "a670196605b85fcedc1cf03f9b5a0176360850c8f70cb9a0e9f6edd595345dd66e5ff7fc8da8d0bad26d9d9977164fe79ca50616e6b14ce0b2ed43784974a584",
+  "@next/swc-darwin-x64@npm:15.3.5": "d34f8927b6d0aa7a3aac3d4972a0626e39421bf00de73167634ff45b02f169e385c9c290b1eb0c89a5fa0bd40d66656ba4bd5ab9b72cb153fc239888356fc3dc",
+  "@next/swc-linux-arm64-gnu@npm:15.3.5": "e0e171330ff40ed641e6a847f0dd4f6c81941dfe8640730844fc584c0cbc71edb88df1c9f320e1a41747b60caf18258242c7c0c3de19ac926dcf0c842e402109",
+  "@next/swc-linux-arm64-musl@npm:15.3.5": "a6de4dcada20aa54809dc1f701f5cb2902681237fdc3aafdc4be257738e1bc492e08e48bd822c62733ae42850f7b8ae08136cf62bd2d7c3255255fe4d2bb8a6f",
+  "@next/swc-linux-x64-gnu@npm:15.3.5": "7d55620efc7ebeb7b047c7f6a1eafd10305086b1ca24042e33db9f273b92e5c33990f5559d0a90631b520530c0ea14829fb71b31ecad42d95217d204be007c54",
+  "@next/swc-linux-x64-musl@npm:15.3.5": "bd71cab5c2c875b2c5a1ee5b055d181b3a26e3c274a9a60aa040ba20074e83f9d9a2d2bc4a3b8e0837983fac4fd19b8457af0f9e08c821cb820c84da1cff521a",
+  "@next/swc-win32-arm64-msvc@npm:15.3.5": "52144f5a098fb8aaf3d2561e9109bb816e173f360377a09cdb43f905d46c573c9079c1e1692f400cba80cc5774e26d77d0e0db78635f744d63be42ba48f6aba4",
+  "@next/swc-win32-x64-msvc@npm:15.3.5": "df6cac326e63f3931019e3da693d6082ac206b8b0d1088c2f811c6c1a3917fb8a8c39710bf968e593deff5129357ba9f9a31b2a8e2bd7c01dd012dc32efc19d5",
+  "@rollup/rollup-android-arm-eabi@npm:4.55.1": "7977b28d6cca8d7640db7ecc4f76fc6e39c7fa6db24a3edeb912a5a3406115ecc9d70c44c46afc51d1b335303f83a76bf1d23ea3eb54e0b41d5c3044d26fe2e2",
+  "@rollup/rollup-android-arm64@npm:4.55.1": "750b5c706ccf65a4c901f699391e4b825c5bf8c42360c30ad070c63a6e0f29f323dd73d1a378143ef2848a9ce0ac2320aeb85368eb32565326b49b3300b49858",
+  "@rollup/rollup-darwin-arm64@npm:4.55.1": "fa5637e268297d44ba608a501a4ef94d6daf83c1c9dec25301b94eb7e3f37696b52be6b9281672d652eedcd24c4e8c395176c4503a94691b982437422bec08aa",
+  "@rollup/rollup-darwin-x64@npm:4.55.1": "e03540b0ec238fbad6688a1d257ec6e96dbdebfac00920f0ff11b883aa911f9c4fcbfb8a79796eb216c6ebb2f045fd9a417b477a42945ea851d17dc29011360d",
+  "@rollup/rollup-freebsd-arm64@npm:4.55.1": "61391fb23925c9019beb6e608917a29aea2de80a1fefc874f3df4817c1e4ff4449bc285a71bd00554e295b64303ba9a1ba153962f6fc2bef9b40578a1efdb6bd",
+  "@rollup/rollup-freebsd-x64@npm:4.55.1": "e5f8c19fb43a252b01ce84a6fcba591213078672720c553a980a88b0005de17322ee713a20095e2c7a2e92feda7177bfb4d2d56cf4cc84cd3763d3bde86676f9",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.55.1": "009639b83c1ef9a9e7d446fb937d92f1ff429ef95c60b9cfbbe8af82ea1bab4efb509e6e5a0df3a2dd5e90ebc33dfccb391152ba5272fcd311bcc7e921a72cdd",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.55.1": "0f08bebd570ef1239f204d5e577be401aa6a1d71f947fb73116e1af5b12e7ef67f5ef8893ed604a058e065a3cddc7a632bf78a28a78c8d6694793be1075cfc65",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.55.1": "a9cfb414e6d54e67958650740c1205780be0054a7ee4c507d320c1180ff3c78e67f4243eca59c5e3cd6126ad4310ff1b9e886c42464673c68a5522e8789eaa6f",
+  "@rollup/rollup-linux-arm64-musl@npm:4.55.1": "93dfed6c7899266c0bd31c93aff6b3ae1cb457725fdbeafa3f25512d2152f656cab34fe85212546acd772e6e064ace886263dd8038f06bbe73abad92bb7675ac",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.55.1": "d132d1964b3bccb79dc8d50e4e1ed1950ebf5832458c2eded1c8012bd8704ba022c17ce177be0245cc80291db9e7a4cd67de0aeb3187f97b135421f0019c8e74",
+  "@rollup/rollup-linux-loong64-musl@npm:4.55.1": "23f3ff2f51344f7ee00faea8c79d640ee1ce72bf051497f5b0b573daf4c81a84f78deb31fc5d4cc9a78cdbaafda4012217b3d19f261841e638b8620587449808",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.55.1": "ad2e4d1a2c21cb807b6d5061f653256b26d16f039846358ea40ade27921883e2bf180b8293cc0d19a625834938b411bed54b6bc791dff647d198dd482aab0ce7",
+  "@rollup/rollup-linux-ppc64-musl@npm:4.55.1": "6c35161babfae55d63caa2ffe34985faa891c8c3e39259ecc67bf9815759ed11a6291935a5796323b954e6d7ca310d9097f66750637f42a895a68290ddb627d8",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.55.1": "bc336ba42aa462bd53b63bf57d8625555e407b99e1b863696aa25b5bf92bece017407603f04b28f208bd9ce4661c34d5d933a1fa7799a47ec4fce73c5b473078",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.55.1": "c097771148f27cab22246748f736d1c9fe9dcf07a57e74d96da42cef9fc2a15188dad115565abbb3ecefbfcb101ecb270e1c6641fdf5329bfd6433574e56224b",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.55.1": "6ac4638983d52ac6c2983f06d0c4315c0040ed724bcc6e13443d904363bbf1c2af02888f09d4d9f874a2aaece127fe863e697347c862b78be77c9c2f7d426e3c",
+  "@rollup/rollup-linux-x64-gnu@npm:4.55.1": "2d673e4dcb64844c280888485857c4f4ac782e1cf34cae2cdda29418fa2a6c2cc94222affa28443450a7b53c7194294d4e93af04db51bed7555b55c7503ef3cf",
+  "@rollup/rollup-linux-x64-musl@npm:4.55.1": "167444a5a61f85dcaadc10a352aaee070b9c83f3f6fc5474f131aa4e16b82c091a1b6275ca6123ff1601ac8fa758f99fbdff40dafda4ebca773e9f511a86787f",
+  "@rollup/rollup-openbsd-x64@npm:4.55.1": "ded152f0b1072382782d242305f33a26c645bf5b88fdc76dbaf9d04ab9be7209ca9a6f323fe521c87dee6be677ebb917e1ea7963664d20d3479dc0e29ea48ea0",
+  "@rollup/rollup-openharmony-arm64@npm:4.55.1": "d8e3e5bd8534f47551429aa6fd5bd3d1ff6ffb5d2ffa763f1226abb9a27099236559029ac6069b9379e4aa5d4944a163283abd77bffdae4afe3c7b479143e148",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.55.1": "228e53886de21e1becd3971e707182b59e856809ca76f1f94e91bd1aa9e215cd71b7dc911d63557c41dec196a25fbda708a56ce17e5f033c66db7314239ebf62",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.55.1": "aa171c828035fec86fb8f86f1e41398f4fcfbd1aee7d9e0a9639dd7c410b19bb5faae65867873b15204efc41178f5ab49f54ec48a4519f659ad834adad93c6aa",
+  "@rollup/rollup-win32-x64-gnu@npm:4.55.1": "1c257f36ba62999b9f39af1e97f6175270563b0b0db404c1a897aa28733493f8b54014a997842e5f992639385897c7f59a3648512814858894f8a7498bfa27cc",
+  "@rollup/rollup-win32-x64-msvc@npm:4.55.1": "9b87a9a0b31a8b6a9bac8c30747026dfd8838b3e8bb3424cd9b5ce61ba9837b46016d7044e94eecf0ee1aee787a00df5e5332f0f685a2e6c67ee20a2a5dfdcde",
+  "@sentry/cli-darwin@npm:3.3.3": "4dace40f503c119d8b1091181879152c9336a1f47573f255f6ce8950b72b80ddad87c3150d61ed8527a8e7c31bce8c69346fafeb9de76663c1d3b029525154b5",
+  "@sentry/cli-linux-arm64@npm:3.3.3": "4fdd804d99bc4d3c0ac7ddc6c48d7fa4e53a1742f68a7939a53bd59fa420dd914aa6a243da359b876f812b135af5f29440e5b77db9159022de11221fcabf2c14",
+  "@sentry/cli-linux-arm@npm:3.3.3": "8c82487274ff7e2b51f09ed8e25caefc0423df18af6e4e244a49c3390d872132d3498c806c1bef0b89772976e6276f620b33cb532c6e622d58d4bd27ed1a9e22",
+  "@sentry/cli-linux-i686@npm:3.3.3": "77d7eab7a576ab46173a431f48693fe20dc687fe849cd3382c4b68f71a1fd57301a898dec8498ff88cbc56d766d1505b04bd2ab219765eecc73841f54389f9f7",
+  "@sentry/cli-linux-x64@npm:3.3.3": "b9ab512b76eea319511ce5bdfe4f3882c9516e80c58eb56f2953ad3096de8f2a3b90f3a1fc615901d8934a63be4067234b7f5527f54d0ff47fe9d3ff88dcc0f5",
+  "@sentry/cli-win32-arm64@npm:3.3.3": "b6aa8dd66a8207906f375a8295479579f9cfdd4141ed60adaca7508b9df7015fa16931d622179b8c74418f279899ad3c8093756275ba15bb2fb01ed42c0a0a18",
+  "@sentry/cli-win32-i686@npm:3.3.3": "c68d6e9a0305a8ff47e81ca3353877a86bc5c4fc2d8760cbfc8aa7a042aea8a5081c6daacbcf305d3c7e61a54cfab4a73627060570f3ca85d703fec21092b8ed",
+  "@sentry/cli-win32-x64@npm:3.3.3": "7688bb4033dca777ab5836717ae9e28a72d08d9c5f5417a832a2b4281ef0e5c64cefc18fc795e366293d81aca926638cc51e8e251c5f43df97e354b9a94c72f6",
+  "lightningcss-android-arm64@npm:1.31.1": "d5d95250f3f5f34c228805eb9de3657f4c7586247ad0c12d66a1955a17d49bac2c71dc4ed9835d97e9c7897f65ba31e65a058d3df396ae6dce51983134550124",
   "lightningcss-darwin-arm64@npm:1.27.0": "1cb161978e4e49df43e7701a9f8a5d05f766a8b76a084efaf3c3d3c488076156a48060cbbc257a0fbbd07810e63f8f632af036bb33e2a150c9764aaf61e18e37",
-  "lightningcss-darwin-arm64@npm:1.30.1": "bbdce4ee14b3952699e6d07c539cf4bd678853bfd974e3107742198dac38dfa6d40c6ea80163a7026aff662dd7d3a462a2bee9a18448c75c788659ceebe2746a",
+  "lightningcss-darwin-arm64@npm:1.31.1": "52f04cb42e1015595d10b019e2663c8c251a933222ad69cc638418e07b1db4e22772e713ae22b4dd749d1552c2adb4366d5621e7b2406a5e65e410739d33c0c9",
   "lightningcss-darwin-x64@npm:1.27.0": "dbdb76a2591f0b3d496d71559c4580b39d4ce406a5300e2b7c953a9fcc21da1c1ef23f7efce6a9214f40dde605d33c0db1693f402bea6d0d9a77a0c95b8de37f",
-  "lightningcss-darwin-x64@npm:1.30.1": "6b88c182be0de82858983ec374093c2cb13cd58139456e25be215fc55a7a8cbfcd6f7487bee1507fc024988a1f324d7cb26b3f195893d5a69ccaf252dc9094eb",
+  "lightningcss-darwin-x64@npm:1.31.1": "e56f7064f042a645f39673739061a2c3c38626ed15c072619e33af1f18903bc362c60265eb1ff720c8ae916c95279f822820952ec578987063cca57b8457b5e4",
   "lightningcss-freebsd-x64@npm:1.27.0": "59e8ee6a087821c92676b4bae8a440e07d85cd1be24e3507c1efdc778b08df05eb15dcc028dc73b1c341425486e878dd1425399331d6f33d555c64e4cfb60f9d",
-  "lightningcss-freebsd-x64@npm:1.30.1": "731a96282db6afff3f57e8cbb73f51d06455231868b3b311a772ee11ead9c57538fc217d0956df4f177dbb805fa4fc761734440f6d2bb8965963b21f06bf63c1",
+  "lightningcss-freebsd-x64@npm:1.31.1": "ff364b2463f78d5a009e887f8d7a6948407c1b7d3b611a63b5c75f4fb8154c657f2a10a886e71922e0b25199b25d53196dcd269a37cba8b6b00447a8ccd4106b",
   "lightningcss-linux-arm-gnueabihf@npm:1.27.0": "70f7eb06045a0fc06b5a137c97d9170af446db74fd4f38236eea8414eff23cb963dafcd98edf59aa20b25d311348230a8295498bf46b48dda7040e132dd89a43",
-  "lightningcss-linux-arm-gnueabihf@npm:1.30.1": "fcf07f54c4d7d056f9b57d39e6df1c6f60c02ef4ebd51eda76056d35d89b1307af8737e44076d2b1f85348d2b1b9c61bf2220c5347389a6d40ad8bb12f34b5cf",
+  "lightningcss-linux-arm-gnueabihf@npm:1.31.1": "d80af08df62177f7e1acd45362b94d7f842650e0a6fdb8a1fb078d59338e8fb47824b34c60043f67b2da9f26ba462a9e64b4cce89dd502868823bb6a005c1790",
   "lightningcss-linux-arm64-gnu@npm:1.27.0": "abbd9c30a17fdeec9705794663a7b6c22ba9ada2aec2e8e3332b5d4e5af8fee67df27a54de62f286c96bf8b33eedfd0d8b013a37fe7a2cc660ed537741483681",
-  "lightningcss-linux-arm64-gnu@npm:1.30.1": "bc82ce2e96ffab4b0ba1f9adacf63f461c3f6221bcbc955104c05e6e8c2c6ed8863421663e0e4148a682b143868d07190c38e9f990915a80ce9692f963132320",
+  "lightningcss-linux-arm64-gnu@npm:1.31.1": "8081e72b4e07a45e6c68ca126973461aedadca9d901e6edb604069ee8a222cb1c627910ac05096afdcaeaa624f48a792d4be442400a97a0eead45a0fdcc75975",
   "lightningcss-linux-arm64-musl@npm:1.27.0": "c29591ea1b8e96dffc8a8e8fc70fb585d539594727067dc9be6f5c1247516747df6df75cc5ee2557a2d91bbb4edf406a51dc027d5d246b41db34d3ced29a3c09",
-  "lightningcss-linux-arm64-musl@npm:1.30.1": "2ae25a764b8ed9fcc1977dc1786011e68db23bf3343168fa2d4a9a4bcbb73c7aae258cdcb879d68a3a28e22343705ee435517d3f045e49b15fbb65816d74a91d",
+  "lightningcss-linux-arm64-musl@npm:1.31.1": "8c84ffb41098e820b0f975383e7665e47f033573ae53070d813c7ea44c4573720b22a068b9e7d422b2c1f3f19829afa68eb31f2c3d966f455a875ef679972a1d",
   "lightningcss-linux-x64-gnu@npm:1.27.0": "42b7f03e0bb96f74c25ab28382bbafe80b435068694ee530ae1df5214a193da48e23fee476a920f0d59f499ed414061094001ff2d9011f1ea26619d8aa29242e",
-  "lightningcss-linux-x64-gnu@npm:1.30.1": "190ac9ba1b9a4bf658a9e5b3c5702546ec779a7a5ccf5a4e06e5d46012ce6cad1842a9b1e717498bc759e103ba7390f42c9b8ba3e67157adec8e7162225633b4",
+  "lightningcss-linux-x64-gnu@npm:1.31.1": "939b052a7aa740089a657ca48e34059180a9eaa11d02349b16d21ed1a940edb3bdc44f30faafe21a70de57ba227c550fee352f16c552f552c78342283180eb02",
   "lightningcss-linux-x64-musl@npm:1.27.0": "dba0afc9ff5215810ca18acf0350fa2147051ec6fea0b7a3df036ed7aeff79311a12f663abff9e26740feb896a64fa9b459c9cedfbd71e2a3c81f16b53610295",
-  "lightningcss-linux-x64-musl@npm:1.30.1": "fab6ed75d747024fcf46212b9edc7d1daccfbe4e7a06dcd0f9e841c6a023e61e716751747f9e8aecba18495adc9ef6bc20b24616d5c15c87f5dc1ff9ce1fd859",
+  "lightningcss-linux-x64-musl@npm:1.31.1": "83757ed4a009f5aa7c783afbd1045e5d4aa3867626212dc80435355749675ef8f2466493e14fbace2f09dc84d68b45c278cb6d5f5383f847f0af36d027a8b8bc",
   "lightningcss-win32-arm64-msvc@npm:1.27.0": "d70c76fec9238c819a0b39a51246e28c051f1db9083f909c273fa8f4ad7054b00c67bdb5c9d7bb6d86f4653e7c898b8e0b66966f46d75c313123365b18578299",
-  "lightningcss-win32-arm64-msvc@npm:1.30.1": "2cc285e89f66323ecae5ec41a6b1a57500d74a549fb392829c99708d5a5254d709c0ccd2d8fef4f6c1fc9a55c5bd51eca633fa1f2228563f884545668adc1b17",
+  "lightningcss-win32-arm64-msvc@npm:1.31.1": "fc3250d2bbaaddd78f88f0c2b1968c22c9b26938bcb7bb960c4f9575cabd14af007f8b828dae3766895b537ec899d19be529a1c87d66833dd891d4dab76742d3",
   "lightningcss-win32-x64-msvc@npm:1.27.0": "bdbbc028258831f32f94ce1700cfa967d6db03dee818b98afc33c703ff3275f55c173844ac8cdd91c4acc4da43af49fa076dff9813811a04479f62da324d7bd6",
-  "lightningcss-win32-x64-msvc@npm:1.30.1": "60bd930e71fab0fbf0250406d4791bf27f0b9c8daf095c8d5fce9f3e120d24753e309eb6fed956043fc6a6cbb6d1da30fb0862acb54fa046b5f9a2e69908b6f9"
+  "lightningcss-win32-x64-msvc@npm:1.31.1": "509948fd887946a3fffb066b1a321667cde6297f3c2c0aeba829d69e6f05ac457fe9cca4f5a20c88999ef87beb8880751434e8513bd29070ead42afcb387eac5"
 }
diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index bf2ab7a4be65..8eed8166c0c0 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "linkwarden";
-  version = "2.13.5";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "linkwarden";
     repo = "linkwarden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S6MjWXiB3eJLy5V1kQsGD1zzce/trIGUwadDlDxZMiE=";
+    hash = "sha256-mcdLOHGm0UyNDCBA5aheUAfsUONL/Q/KeVtwXTVcsxQ=";
   };
 
   patches = [
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-TCjTG3nbS7uTJA9eVe0imR6+s73yu2FU8Vk3nwRKd4c=";
+    hash = "sha256-4Qo87kZ0eKHDL4K4yd7rfJwQ5rO1ho2JOvup4nIDMoQ=";
   };
 
   nativeBuildInputs = [
@@ -123,7 +123,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postBuild = ''
     substituteInPlace node_modules/next/dist/server/image-optimizer.js \
-      --replace-fail 'this.cacheDir = (0, _path.join)(distDir, "cache", "images");' 'this.cacheDir = (0, _path.join)(process.env.LINKWARDEN_CACHE_DIR, "cache", "images");'
+      --replace-fail "this.cacheDir = (0, _path.join)(distDir, 'cache', 'images');" "this.cacheDir = (0, _path.join)(process.env.LINKWARDEN_CACHE_DIR, 'cache', 'images');"
   '';
 
   installPhase = ''
