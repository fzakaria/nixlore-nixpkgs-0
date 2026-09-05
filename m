From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] outline: 1.9.2 -> 1.10.0
Date: Sat, 05 Sep 2026 18:09:31 +0000
Message-ID: <560279.patch.6f23bb2780b7@nixpkgs.nixlore.dev>
In-Reply-To: <560279@nixpkgs.nixlore.dev>
References: <560279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560279/commits/6f23bb2780b7ff9cd243521f556745ff7cb7b7d1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/outline/outline/releases/v1.10.0
---
 pkgs/by-name/ou/outline/missing-hashes.json   | 83 ++++++++++---------
 pkgs/by-name/ou/outline/package.nix           |  6 +-
 .../ou/outline/yarn-4.14-support.patch        | 17 +---
 3 files changed, 50 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/ou/outline/missing-hashes.json b/pkgs/by-name/ou/outline/missing-hashes.json
index a14c79a082e7..0b1dca8f1bfb 100644
--- a/pkgs/by-name/ou/outline/missing-hashes.json
+++ b/pkgs/by-name/ou/outline/missing-hashes.json
@@ -25,6 +25,9 @@
   "@esbuild/win32-arm64@npm:0.25.12": "f61e582d7a3fa474cf764573dd9b54a48bd4f0bb0684f4a588a79a1ba0fe37447bc8bc5d2d8809d1f27022ad0c95a5728ce7d2b5941dac78607c1e50ca14c6d7",
   "@esbuild/win32-ia32@npm:0.25.12": "4c135f8face7b6e5682efc5972367b579f06656487d1859c3e3165d5e10a95c455bb0aa69339fc3db215084f3229ffb954d87b2780645993f70dee883cb9ba73",
   "@esbuild/win32-x64@npm:0.25.12": "7db86204f566c4d1155458c6e383d5f560a3f7e00475c65e97549e30a222bac66bd64cfd422691a7dcead2e0518e50aab5caeb7f525dfea6875c3209d6352e8e",
+  "@firecrawl/pdf-inspector-darwin-arm64@npm:1.11.2": "dfca329b296864db252ba5b87ac80375874e08b853f8bdfc0af2cd6e9c93fcee5a2634d46e8a1cd771bc1a3cf522695196b68e26fb258979c200ce93514945cb",
+  "@firecrawl/pdf-inspector-linux-x64-gnu@npm:1.11.2": "3fd28e1ee5465991e0cf4a33e56b7a2c2dd0173697cc8ab5ae3d580b31add477189b41cc22479b6e71fb216bb6103bd7cf264b5c288a2f057346208fb10f442e",
+  "@firecrawl/pdf-inspector-win32-x64-msvc@npm:1.11.2": "e50db05a826137101f22d114170251edc33163a9547a91f4f6ee34c523460c59bdf5b7d30c63b7318af259739889daad0ed4b643f3f105b5e20e196f3dbb7372",
   "@msgpackr-extract/msgpackr-extract-darwin-arm64@npm:3.0.3": "f8d48613de17e5356d273745042bbc7c0d345e1e4e5e88ed1132a3ed9ca65db9f8b908a708383d7a58ede276c105e7c9a2887fad00d5e47892010466e5312b47",
   "@msgpackr-extract/msgpackr-extract-darwin-x64@npm:3.0.3": "270f8831d7f6d61ff36e7118e09ec13baa633bb22dd57fa3a9e6af67f7036a3fd1beec4c8aad1c72639522300364cef98bc5ba2cddf67a3832f8a35b7fc45502",
   "@msgpackr-extract/msgpackr-extract-linux-arm64@npm:3.0.3": "326c19865ead39017326dd8066cde30adaf87a62b968a22d5e5369691817086f681fc291be80b7c61c5496fe915f6df546f41e14ee18b896c54de5099cf147ac",
@@ -87,46 +90,46 @@
   "@oxfmt/binding-win32-arm64-msvc@npm:0.55.0": "6b60e8f6d17b613fb4c0972562cc30fb52848f432d93053933e2b308a1ca6b278ef76512cb7f9fd6b1f91bd4d09f682fa30a84a04b6efeab18868b9d13c57f3d",
   "@oxfmt/binding-win32-ia32-msvc@npm:0.55.0": "e62d050b0bd25ff69a0e05871748a0f1ecbab6422d316011dde1ee7282b3aa486b935b696c227f1974213cf694a2ddf990612d60397082be980e8baec4e91ef0",
   "@oxfmt/binding-win32-x64-msvc@npm:0.55.0": "0253d8ba81515c47cb3f1e50a41f47b57c6bf8ec547f9c8a95195e109f9478beb37a69a304663499a610514c4f2f778f91be9b62a6bdb953e1b85a8430ceee9d",
-  "@oxlint-tsgolint/darwin-arm64@npm:0.23.0": "e17e81055c2182b06ec51766941d1ae6a0381b4a1e052b026d2f592e6da3880258ab19e064bd118dcc48f86b60a18c33b4c8abaced11370da3ee0c4ca00e3e5b",
-  "@oxlint-tsgolint/darwin-x64@npm:0.23.0": "37cc945adfc7b647880f76bc67d51eac57a99cac22a096338eaebd1e2f37b1553124f244bee52e7f8434820dfd909a2ea95c383091f6d3b5e79636c6cf09b660",
-  "@oxlint-tsgolint/linux-arm64@npm:0.23.0": "8e86218c4d947affa90b2fd148d75899f88fad013cafadfd7f3e7d780230f23af982502c4e3c28c418ac39b3ecb1e19bb9e00011176950c93ecc7a95b95df307",
-  "@oxlint-tsgolint/linux-x64@npm:0.23.0": "6bf6a5ff95c7bc92a6a6590db83f9b6dc595b60cc5237aa4262f7c9c5ee025b351a6b541bd01f7c9ef5d5e48e636d758e3e23242197a7d7181c42e99bb101879",
-  "@oxlint-tsgolint/win32-arm64@npm:0.23.0": "19d0e140073c7bb4b0df1845df03b33fde14889331c99978d4052aeae8ae288fbd1e968ab7ac163f39d0fef35ac026f27f049eabfa713f69a8bdad5416ff509e",
-  "@oxlint-tsgolint/win32-x64@npm:0.23.0": "c4cc0d3155382b81e6949297b993db383b37130dae254aaa450e72d5991b7d8ef9d34dde95e86f42297ad896c276eb2a5b1cd54da101dcec09153e99a8fa8e0f",
-  "@oxlint/binding-android-arm-eabi@npm:1.70.0": "576c756510ae4141c731669f45d89d4e66b80c40e094c492d5a96f6f6fe8e91af7010ff3760199a305cf788310692f832dc059ef38ccfbc74ebcfdb7afe6ab55",
-  "@oxlint/binding-android-arm64@npm:1.70.0": "85bbf851de0860fb18bb8c839ef50edfe95a2eae9e59a393055f1ece175e5b5324193c9be6c784e5d97ec300e7dcab4f83a29c7e50346b36efd7c16d8a901a19",
-  "@oxlint/binding-darwin-arm64@npm:1.70.0": "1b80940373898596c5fcfba65815581ea34ad916d41c97894f626abce094acac8555bf416e308b46ae81afdf42623618cb7463863a159c000ab130dd25bfdfd5",
-  "@oxlint/binding-darwin-x64@npm:1.70.0": "c84cdc76878cd085c2a2a963e5fac7d2e07fc7601e747404710e074a3766ac438438a047c48745ace76eb59f92cc8ab72036868af10068a549ed694301d55978",
-  "@oxlint/binding-freebsd-x64@npm:1.70.0": "9f76aa70ca71851978a9461f2d2bb3b009bde4a06f930b3f59e35a803c4718961cd7cc64b6d20996832529fe99f5d47a0c8a9fe5137ce18b7e9c879a0f721b0d",
-  "@oxlint/binding-linux-arm-gnueabihf@npm:1.70.0": "0755e542d531ff5a282714bfe6b207cd787f959952bd7cc3dca1567dbbe414cea6e50a99a1e83950b2e2ac4909c8191206cb7f592636dd332f0e69c90e2af641",
-  "@oxlint/binding-linux-arm-musleabihf@npm:1.70.0": "116fae450766a6d935c1ea72cab0ae34b07a0131bc81aa40741c506c682392d6f988fb4674aec9d27e43f3621df6d3a7c6621226d2884b26540db9cba289fa90",
-  "@oxlint/binding-linux-arm64-gnu@npm:1.70.0": "078d14a8c161453c885f85a96d8ca65875d2010decbd53dee97ed5b2e36df6a2bb4e49e5a8877ffafcdcae87442af560579be2bc504689d422b6bb6e1223ab04",
-  "@oxlint/binding-linux-arm64-musl@npm:1.70.0": "bf470dcc1fe242e2dba012a78cbd9aadda938e3864125df407457ae8a3d6372768b3107018ed935e994d567660d65b114f8125a29cb6aeaa28cd0c3c9be1ce8b",
-  "@oxlint/binding-linux-ppc64-gnu@npm:1.70.0": "c2c6e315722208d0a5b69b6914123879fb575d1a47114b86b6bc642978305302e4a442065eba68613870d262f37bce4d76f94f2e33ffbfa009cdacc7d911b3c3",
-  "@oxlint/binding-linux-riscv64-gnu@npm:1.70.0": "281cb6a85618c8d18416976627f5aad57efe9c6f9bc4a3f9846832616d38aff1811018575aa4e86446d54eb56bfa9a50f3fab50b79ed3fe342cff3e02894ec97",
-  "@oxlint/binding-linux-riscv64-musl@npm:1.70.0": "c583ba96d48900d3d62aaf9399fed3b1d4c0f6310883192c5dc1624baa6ab80428453eeb56452cbfd636359b853b5582895e7075d844235d79d3f8227a606910",
-  "@oxlint/binding-linux-s390x-gnu@npm:1.70.0": "a831b82844d8de4d9914c8a7083f65460309a00f2cd06e01b5b4b5709bca10261143c8742c5f332e76a477a9f49706d91ba03700f68ca973a689226509d1345a",
-  "@oxlint/binding-linux-x64-gnu@npm:1.70.0": "8aec65aa456257f37462083fa532b7fac14956320dc5e59d94b7fa2bf38783ffb30e0b1d01ed86f097bffc922f4e0ee7b5381aa17e3e31342c30191dc91944cb",
-  "@oxlint/binding-linux-x64-musl@npm:1.70.0": "cbfe64382cd29e256146e03aa7d424ba52d6cd097f413abf4e905b4eebe8b1a71aade73a09fe4afe7b1a43be3709161c0d0fede9042678eabf406dcffac9fd33",
-  "@oxlint/binding-openharmony-arm64@npm:1.70.0": "f0138fe9858816026bc50a84332a53d9c9c7121b621539a1d3de87eddadb2c5c8fb387ebbb4cc6676e99a9b16921db9d6138570d43c217d41c215751f1ac357b",
-  "@oxlint/binding-win32-arm64-msvc@npm:1.70.0": "338873a04a5c00ff76be3bcdc1991cfe65c35257f1703b984da009c6e0abf31d06a6b3b3943d76db4c1423116299d6f29a1c0485c4f528cc24b49b3ef1302103",
-  "@oxlint/binding-win32-ia32-msvc@npm:1.70.0": "3149d183b7f4d8c90348a24521d0a442d3673b55e4e0a6d2bc26e618e57a33f24cc76492156254d79acaf986803ebdec8d7f310db1547802a49c5e0a4a0fa593",
-  "@oxlint/binding-win32-x64-msvc@npm:1.70.0": "bc410bfd875fe7e677bed2c8c90a5380155543136130dbc363a72c796c84926e1e79cf072da040ba82c87f5d1ed616e71a17caebf876a76d880217d22760a698",
-  "@rolldown/binding-android-arm64@npm:1.0.3": "35e2b7f9e54c526cee5433351b0ef376dd1657d8a6eecf00512dec4720bb02594268bf8d3b661199917bdd286d4370bf3c3461b08eb74f0eae77bd13585e260a",
-  "@rolldown/binding-darwin-arm64@npm:1.0.3": "7e7d168d091053100a785c0240d6d6134039bf0fb7a658624fa33426b148e9b8131d1690729b32a7b1e65329879c15601b7afd576e149ca6feb6302c530ed860",
-  "@rolldown/binding-darwin-x64@npm:1.0.3": "0721c045d1446138e49dca250c8716c1b2eb4f1595bf1226a2c273befa063f91c4623e4cd5d338e969626e4281541b958c4a3d4649c0c553da0ec42292450a8d",
-  "@rolldown/binding-freebsd-x64@npm:1.0.3": "faa48a73ac1b1a4af8ed7b67932a59b62f139d76f21d1ccbe5efb5ab8a5a61e1f5de0b5d9367a9ecd8759bdab3aa1734aefd2214bbe2cfc4b0cb119f6e5391da",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.0.3": "fab607d7639bf6d3393f6e0da0c9680e2d357b550abc50d7dc60cd45e25c788cddee38deac074d9c987e22532d83dcd8a76564710654663bd65622a190548c72",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.0.3": "a067fc8d80a6af88893010abb55d697221afa8f9d3f468082bc759305f2decbf16f8655a5313e6e608d1b2f103d28922607290ab85d575b78930bc9daa777204",
-  "@rolldown/binding-linux-arm64-musl@npm:1.0.3": "b1264d8302780c991260991733cf156c1ed43fed66fce60e5a265577aced196b92907cfcbe8d3262621b8e08106f1f555743c601fe60676c08ffae0edd821128",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.0.3": "82f33061f5003b99bac68a0637bf7665f6fb2b22cfc025e4d7762afefe703af2acc1cd2df8ff07bb000b0eecd3e59959992481a5b03794604af090eaa843c70f",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.0.3": "a6a3811352aa5db6a793879bf405bb98eaeca06cfd1aae959a9ed70db39b28e0a022ca50524cdd26d0447fa7b9c5ef913281cf543f816ac6e3ea6b6d620af88a",
-  "@rolldown/binding-linux-x64-gnu@npm:1.0.3": "13ece4e580f022a1a70031da2036448097bc38d040d1e87ee81cffd9e1ab8b64673e92843718470e3d07ea664171dc2c20d766cbafbb0ca8774e3c4f0b122c7d",
-  "@rolldown/binding-linux-x64-musl@npm:1.0.3": "6beeffe835e820679868021e01fb629fe124813911dd625bd3d24b1592450c06131b360e284396aca04798e6a85f988917ea00e95b3ea087a32a45441bad3235",
-  "@rolldown/binding-openharmony-arm64@npm:1.0.3": "f8e8352edde4d2345e3e360bb050915daf0d9ee4c491024a08e56088801994f2cbdf0152f81115a089c1870863e6384135765126114cf8481933bc15678e1dde",
-  "@rolldown/binding-wasm32-wasi@npm:1.0.3": "3f73081fc41cbd8c117183fecb0f491a71278472c0640b54e57a3a6705005f54d7997c610244d2ff651d5d688a20596ab1119e3dccf607f59fdea4ec0621da49",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.0.3": "a29f05721b276acdeb7f00b43b9c6241f9c4cc60b820d6b9217d205cfd0ee66a82a29da501e60163c66ce7cc8cb6362f88933b466dea66e3219b38d15954873e",
-  "@rolldown/binding-win32-x64-msvc@npm:1.0.3": "d6afa484d89c9479561a0621709dfc9737584515f87e96fa74f7d153bbde74f81b6ba7aac92187189ffb4dd1795fa152c596a04ae9a41ffab7437babc5a15838",
+  "@oxlint-tsgolint/darwin-arm64@npm:7.0.2001": "46fa5b830e9381d1d8d9fa25eebfe7c68503b989aed866ea8b459dbd83ee1338da37d9926f271ba635af840fadb4e06f8ca02b04fec920ef910a927098409aba",
+  "@oxlint-tsgolint/darwin-x64@npm:7.0.2001": "c15f79484f8ac925f273a641490bb5dd1c59216b37ce4184763e65129c65258f5ef4a8e05f6d1071cf9826f39b96815c65e1836732b837f9b89306ffcd070f2a",
+  "@oxlint-tsgolint/linux-arm64@npm:7.0.2001": "5dd3fe7183d7179ecb28d9c07666b0a4e838ec82211d4a5a4e8bf4c0c02595fb5f10cde241c61a62e77b9d11079a1bf4710413814f6f194a18abc04ffa0d1dbf",
+  "@oxlint-tsgolint/linux-x64@npm:7.0.2001": "2c104f32d3d027179921bd55761ffd558e2d9291622e8ef2e8b546a55df8f0c3df2fd0824eef55731dd8b6f2efa5860931256b309fd9cc641336df735df5fd98",
+  "@oxlint-tsgolint/win32-arm64@npm:7.0.2001": "38288a3c3e2d982888f676bc0791bd7a6e74bc8647f5d32f1be20355e85996fd76541150f78e8a488aebd2bc01a125f1074c8472eedf0f59f611d759c643865b",
+  "@oxlint-tsgolint/win32-x64@npm:7.0.2001": "1470427e30927f1d0e465d340fce71f0f655b309bb1fda13e096dc14c38e19a7ae85ce24613ddc0dfe42c3ddfffc1bdd5f66c9dc44ba0673480ae7a3f74d418d",
+  "@oxlint/binding-android-arm-eabi@npm:1.75.0": "3e065696bd8dfde9a76e99ea9e241b90a307058d63ce255757f6d45cea4ee91d6fbbc08a7c988a0d900f6e3da4c49da49e3987184cff8814aa77f96592a105fa",
+  "@oxlint/binding-android-arm64@npm:1.75.0": "ccc0f443aace87f49430e4e65a3b449fa44f082977c30e70027df3b4fdbdab6c5ba77caec9d148a35f968db056bcf3d450f0b58f371bd0b6e173c870c8f4d324",
+  "@oxlint/binding-darwin-arm64@npm:1.75.0": "f50ed77a6515f0234bd19379db548c27bdf3314b33fcd85afd40fb1dc1d295ae149a01f00e1752ffda16d6184c86e8a93731ade890405603fd6a54bd21023044",
+  "@oxlint/binding-darwin-x64@npm:1.75.0": "c64366e77a16342bb99ed6fee14bf618e9f1f2ecaf483faf8f55831abe0f32969e04596ca462e3a488ff316969e9e3cff2959c367211a9a5c3cdca0291a933c9",
+  "@oxlint/binding-freebsd-x64@npm:1.75.0": "a37de58473b41e2dcdf3c96c88e6decdc024edf6c3de010cb39ff6efcbb215dc0489d31923e2c3b2f8f2ce9c6a860cf5c2cb83e2a4d4180cfe2ee957073c5315",
+  "@oxlint/binding-linux-arm-gnueabihf@npm:1.75.0": "f9880267f5c87a6bbdb83c4eff6e7ea92e7c34c0ccf5340faf11aafac5e3b3ce7989d9866448906c9352693132465bb626d5017f765d0b6b757105726d2ab9b5",
+  "@oxlint/binding-linux-arm-musleabihf@npm:1.75.0": "56540340b59cf830eea1062f07a67965e569588fb410efbb8e6ac1e8176d0a78b4f39e4269b79edf1d320b64c1e5f2f31687161be05fdc518858e5337d78898c",
+  "@oxlint/binding-linux-arm64-gnu@npm:1.75.0": "2852f07b80b3f5ec1fd6ecdee02f78793f63d5ae7faa1e16912332eecdbc7cd463d2fca4f110cbfdbd49573d1480186203b3e0d31c808bd92d806ee9ae7641a1",
+  "@oxlint/binding-linux-arm64-musl@npm:1.75.0": "07b4b9e315d234cd892407750ab407ddd19ea3abf8f7bf379c94e677efcccd020c8a82c7fd04d2f0a1d862961e292672651d1952e715d40f502422379270c469",
+  "@oxlint/binding-linux-ppc64-gnu@npm:1.75.0": "193246d5709c256b96fa110dec7ac5587c9fc274caff769f15cc72c7142541fa8f8e754d701e2ea779959d2522b97ec2bf688a550c00ab0795fd488124c2ca01",
+  "@oxlint/binding-linux-riscv64-gnu@npm:1.75.0": "d2b74988c8cb206e3b73fce43e194241c58b83a70c18cac338db3882fe8bd3dd4726e28dec639b068e9157ed9191ca59d75735aa6c65749a45e2ba511c543397",
+  "@oxlint/binding-linux-riscv64-musl@npm:1.75.0": "e3cf36529fc5d852793daed200f055853110fc76b5ac4d00e00a816e5ee27f494c383d90251c5ec010e26921cb9be677702fc9070202e033dafdbed903a139e9",
+  "@oxlint/binding-linux-s390x-gnu@npm:1.75.0": "27738b93f6d2f7cfb1e549802b4a94d1f4d6ee7f5dabe4da80d02e9a9e3b802a14bae7b906d5d3c6d913b290df1e3d994026a9faefc67638952d259c504c2070",
+  "@oxlint/binding-linux-x64-gnu@npm:1.75.0": "0741b17121d8fd15fac3558859a36d956af384acf635e5009a7f8471d8d870a79ab13e69421d9db3a6b54a18884dd8fd9e75b0d4092c0c1a4998f06726cb4425",
+  "@oxlint/binding-linux-x64-musl@npm:1.75.0": "1e223a3bc323fa95561a50c761c0ee59108c29c4a7413a77bba44fe5cec6a783badc28a1913ae9819a1e2976470dcb173a87106d8c0feabd9b5a6e230309a77f",
+  "@oxlint/binding-openharmony-arm64@npm:1.75.0": "a6d5079e488fb6ff3d2c14019645751870c3747a146392d081b92b8aac59c3b638cb3ad6ec378d55ba2770cbfbb18848b93d84afd9f4228143b7aab03e8edfba",
+  "@oxlint/binding-win32-arm64-msvc@npm:1.75.0": "c51f797f0bb8e61bc57d9a30b2672b740e208ab2069790e4f52e912ecb78396b98d6abaf055d540b919459c4e8088d5640f2b73ef5b1abe2b756b5d8fe0e4fe5",
+  "@oxlint/binding-win32-ia32-msvc@npm:1.75.0": "8f8e97fbb7c4387cc7e1c57b68584dbfd3a42f2783b87b2dbb3237322f3344b932ba48f607594f74d3c98e770e85f95d333be5ca4a5a79d156b4d9fad49a9265",
+  "@oxlint/binding-win32-x64-msvc@npm:1.75.0": "86b0c33ed69bbbe2ed78147adef3dc0067cb1e17591df5c4f1a214f86271192774fe9d1a890f371cec4f727212dd18e407c1bc80cc5f8f03aac420fc5b47b123",
+  "@rolldown/binding-android-arm64@npm:1.1.5": "c94d067b3c923a79e59334cbdf0ee6ab67257beb4357619fd6366233fe5e8ef2764b298824209cacc0a42084ded1a76e19c9cf64bd8c7896e38066c2dc586b22",
+  "@rolldown/binding-darwin-arm64@npm:1.1.5": "f397d75fe0a37c4c2f6251002e5d569119b2f5d3e103a65263c58d8c1565952a4f024cafa1847dc57e59a4b0adfca00124660e6bc1782c3f239d0c7f9bb993af",
+  "@rolldown/binding-darwin-x64@npm:1.1.5": "86b35e4c3f66677bf27f7c122cae56620b2f738c4e25790094b6887e0d516f26633583198741269374f516ca9b1a677b1ab2ff5d1ba1af7b422a5c37c4e5c548",
+  "@rolldown/binding-freebsd-x64@npm:1.1.5": "19e082714aa73d5680307895de7252167e65871800a894a727e7e850cc1c88d7b1599305ac971bdf153dcb41b95b50416a84e6acb9c835fc8010e661fccd6db2",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.1.5": "35b3fe1b43bfaff92b83c3c5aee76db332753455594af09b4b03a627517906b63202f8210567f74ab5f48869d48a409910df7f7a3b6177b03a3fa422ace4bc8a",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.1.5": "5a411819a8c20bbdc676eeb21a66a30dff91b9ce8d4331c156a2486e57fe32e9c5fcf72d03b1959f7369dc8d4b149e2702c2f2fe6523b22ec8b9fc705c01854a",
+  "@rolldown/binding-linux-arm64-musl@npm:1.1.5": "28de26f3b6ba526c54384ef22bb693331e76d43ebbc2e73f88c7d0136624864edf94583706f312c48ef5e76036b83f3f571d2289f97f0bd770b850f861048b1a",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.1.5": "e7d6c198de775b576378108ec14360c65891923dbc1e31420914734a726a858821921dd417dc1440d4f0aa348276b3ca497d1899909cc000ee1a5881b7458856",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.1.5": "9cb65cb7523934ef5b97e9db1d10ec65ba3ef854f60e7608977d3c2b724980b102c866e297db1fd3b05b1240aff3c75d4069e85744a45c55e56bc32efed306fe",
+  "@rolldown/binding-linux-x64-gnu@npm:1.1.5": "574709c6466876443986529d4865762ed6624482be96a94dd154a3cfed4ce68c54fecea3498f164046a604593d857a6e0d81f9ac229b3bbe4573ed73b20fb270",
+  "@rolldown/binding-linux-x64-musl@npm:1.1.5": "0d4734e4322eff798037f9e67b05bfa166408ccdde6fb2add24d59ff091a32ec845fb13ff9b9462bb77fcb4d7a791e9a2c8a3ee3e16854d3d642a4ce69e5e805",
+  "@rolldown/binding-openharmony-arm64@npm:1.1.5": "3d6f9691c63f3b1992bb13b92b51925d24a6d6c65b20fb01add210fd1601f407f7d9448523af53430bae70e0f5af38ef8be106f4208b5470daf6e2768961508c",
+  "@rolldown/binding-wasm32-wasi@npm:1.1.5": "df056f3085b7eef23b6476c61e7c81b22eded254d14b388332f57d08df5c834e11cc2ab90c9c506c62d97d3797ee4b7347144d48eb2e8355e9913ae3c3e4fb2e",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.1.5": "d75c654eabc4c79948ed07a539841878763367db4da4ee74c373ad7bcc7abd8fc7923e94905d690e42edb1a12c7cdee15262bad31510e87e46798251234b3751",
+  "@rolldown/binding-win32-x64-msvc@npm:1.1.5": "95fe450d126ce37235b184d6724b9d39bca9525b8aa1bdf8732e1f42781177b55eeaf92cc507dda9af54f89fcb1697059feda9a407b4903688bb6b6065028796",
   "@rollup/rollup-android-arm-eabi@npm:4.60.4": "713883389421bcaea56b37c79e624da343aeaa28812de226542407bb1e62c3593c24b0b94ee2fa74893963b124b1d6a6eac4b10bbd54c1736923dc67a953b3de",
   "@rollup/rollup-android-arm64@npm:4.60.4": "04117967684c227a7d764e13f85c66093619ff8a800a2004138a258cbfeb4748db8bc477496e0c9421c1cbb1ad5ca92e2665a143c6cdba33502aa59cd2c04ffe",
   "@rollup/rollup-darwin-arm64@npm:4.60.4": "3e7fe7279af3981c4e9b5cc4ca3099ff403545a1b63e2e66c2f5fae400fdd05c82ec430d087c0f444b59fb56a23a5ac3b802129d99c9e13be4a299aa8d2cf538",
diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index add6d2fc50a2..37e6d16ad05f 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "outline";
-  version = "1.9.2";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6w4Pso7I0ojbsbACEZrYuJsW9J2W38jY9uiErMQNeXE=";
+    hash = "sha256-2uKfO2vUSDEOmoLPpKUQBzeU1co8JqsDr59YvUvi2qo=";
   };
 
   patches = [
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-7nREE+sGd6ZUGfZ+YSIIGUaysMSEdap189koFQcV+hs=";
+    hash = "sha256-YvB0vcbaqN8xF2KVl/vkSSMqOpSfikh2z+miw8SeWqw=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/ou/outline/yarn-4.14-support.patch b/pkgs/by-name/ou/outline/yarn-4.14-support.patch
index 6c50d24297b0..fb43b14db1a5 100644
--- a/pkgs/by-name/ou/outline/yarn-4.14-support.patch
+++ b/pkgs/by-name/ou/outline/yarn-4.14-support.patch
@@ -1,16 +1,7 @@
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -12,3 +12,8 @@ npmPreapprovedPackages:
- npmAuditIgnoreAdvisories:
-   - "1113517" # GHSA-mw96-cpmx-2vgc rollup <2.80.0 path traversal (workbox-build, build-time)
-   - "1113686" # GHSA-5c6j-r48x-rmvq serialize-javascript RCE (@rollup/plugin-terser, build-time)
-+
-+approvedGitRepositories:
-+  - "**"
-+
-+enableScripts: true
---- a/yarn.lock
-+++ b/yarn.lock
+diff --git i/yarn.lock w/yarn.lock
+index 5cd3bbfbc..b9401d3fd 100644
+--- i/yarn.lock
++++ w/yarn.lock
 @@ -2,7 +2,7 @@
  # Manual changes might be lost - proceed with caution!
  
