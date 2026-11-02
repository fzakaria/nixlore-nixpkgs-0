From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eigenwallet: build from source
Date: Mon, 02 Nov 2026 13:07:26 +0000
Message-ID: <582225.patch.7975c54d0ae7@nixpkgs.nixlore.dev>
In-Reply-To: <582225@nixpkgs.nixlore.dev>
References: <582225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582225/commits/7975c54d0ae77bdcc2d3984afd35236b8f193bc7
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 3a7a42f7335ea962d90e38128b13eae682cdc76b)
---
 .../libp2p-websocket-system-roots.patch       |  24 +
 .../ei/eigenwallet/missing-hashes.json        |  70 +++
 .../eigenwallet/monero-sys-system-libs.patch  | 133 +++++
 pkgs/by-name/ei/eigenwallet/package.nix       | 143 +++++-
 pkgs/by-name/ei/eigenwallet/update.sh         |  54 ++
 .../ei/eigenwallet/use-system-ca-store.patch  | 486 ++++++++++++++++++
 pkgs/by-name/ei/eigenwallet/yarn-fix.patch    |  24 +
 7 files changed, 912 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/ei/eigenwallet/libp2p-websocket-system-roots.patch
 create mode 100644 pkgs/by-name/ei/eigenwallet/missing-hashes.json
 create mode 100644 pkgs/by-name/ei/eigenwallet/monero-sys-system-libs.patch
 create mode 100755 pkgs/by-name/ei/eigenwallet/update.sh
 create mode 100644 pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
 create mode 100644 pkgs/by-name/ei/eigenwallet/yarn-fix.patch

diff --git a/pkgs/by-name/ei/eigenwallet/libp2p-websocket-system-roots.patch b/pkgs/by-name/ei/eigenwallet/libp2p-websocket-system-roots.patch
new file mode 100644
index 000000000000..b2c58a9735f9
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/libp2p-websocket-system-roots.patch
@@ -0,0 +1,24 @@
+--- a/src/tls.rs
++++ b/src/tls.rs
+@@ -100,14 +100,14 @@
+ 
+ /// Setup the rustls client configuration.
+ fn client_root_store() -> rustls::RootCertStore {
++    use rustls::pki_types::{pem::PemObject, CertificateDer};
++
+     let mut client_root_store = rustls::RootCertStore::empty();
+-    client_root_store.extend(webpki_roots::TLS_SERVER_ROOTS.iter().map(|ta| {
+-        rustls::pki_types::TrustAnchor {
+-            subject: ta.subject.into(),
+-            subject_public_key_info: ta.spki.into(),
+-            name_constraints: ta.name_constraints.map(|v| v.into()),
+-        }
+-    }));
++    let bundle = std::env::var_os("SSL_CERT_FILE")
++        .unwrap_or_else(|| "/etc/ssl/certs/ca-certificates.crt".into());
++    if let Ok(certs) = CertificateDer::pem_file_iter(bundle) {
++        client_root_store.add_parsable_certificates(certs.flatten());
++    }
+     client_root_store
+ }
+ 
diff --git a/pkgs/by-name/ei/eigenwallet/missing-hashes.json b/pkgs/by-name/ei/eigenwallet/missing-hashes.json
new file mode 100644
index 000000000000..42c159d93877
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/missing-hashes.json
@@ -0,0 +1,70 @@
+{
+  "@esbuild/aix-ppc64@npm:0.21.5": "1f48fea96ab4fbc2921756361bc8a0c4d0690f14dc2298a357aa3d436bcd1cd646d490e5d71c4e0fb46b9e04401bc93153d6886456dd0665b6758be643c95a16",
+  "@esbuild/android-arm64@npm:0.21.5": "7a4831b0886c165ed671f0094dcd491235fe503364a261379c84e2225a3c3230a06bce1d3a02316fa8a040b0ffede56c617746dc3b5550549ae3fb07095bb20d",
+  "@esbuild/android-arm@npm:0.21.5": "9fa871018a9f2198f40fde2c672fcb1b9d3ab5ee602644ea4cf68c548ee2c0b6c60ad851ce85219f84886fd29757d8c49bac28ea48a2a16708a088e32dfe673a",
+  "@esbuild/android-x64@npm:0.21.5": "24e477ccdaf1437cabe8710bc052a13b975a53617094a225e39823a1c562a71ef975d860ab895c129a813302495d85387143e27068e62fc897a2ac0335e4a2f6",
+  "@esbuild/darwin-arm64@npm:0.21.5": "67b0e4ebc870d0babb6721328f02b0e75eca5ee8f176220fa194ac5897ce76a27aa4f6d724389a74e1517670f70e766fe03c30875fdebeee5b1f7b22e99c5a1f",
+  "@esbuild/darwin-x64@npm:0.21.5": "a4b6df47edf4b1e91eeca9d7af18f538e25615e00763709a4cc24a8918e7ac93b9bfc2ef9f44086f16257d05ad99e23c1213a7a1397475d1a78f0a1e773af89a",
+  "@esbuild/freebsd-arm64@npm:0.21.5": "a4cf357807f2ea445b5191b8e5488070b567e2b534dba24ce6f8f1a332598ee0b9ffa41b3b0e55cd0cf57e2b56f0f1d84413faba182b81cb43bf19edf58a7654",
+  "@esbuild/freebsd-x64@npm:0.21.5": "8957c1345196e5dabd7d9f290b5292161f5d9955f269051fa7873118cfb5a20c31d70771ea3560b513f879d0948ba32fba915fb1b387571c4fbbb1fbeaf2dd87",
+  "@esbuild/linux-arm64@npm:0.21.5": "1b95b17ed94eb977e38ea9130e677551b7cf0ccccdb3f23a9f8b59b5d67400817c2a417e4f043295bd3f67796853da2a1b1a8ca201ffe745efb40a144dfdc99c",
+  "@esbuild/linux-arm@npm:0.21.5": "6bfcd098ada5e6117d028777e5cc58456c2f570157fa0a0dce30c9d05b8389b86f74bf6b862534bf6994d342946c98b6774e1820880fd289765864b668e94c17",
+  "@esbuild/linux-ia32@npm:0.21.5": "73c249c9918f0c9a9268ffe14fe745f5e7564b309dcea213da08a5e4367ffdfc8df4b004c70f80269dce0f653a3280cfdd8bf9a7a616b5b60649e4faea6e69b5",
+  "@esbuild/linux-loong64@npm:0.21.5": "60977efe24b3b6e1461d49da07dd57c1234992b9d2e6ac7d0dedfee538321d42be25e496ffb193121d3a6c6ca6ea6722b880e95695824dcc6643a3d9426b2296",
+  "@esbuild/linux-mips64el@npm:0.21.5": "20fb6c8f6e58f66cd4351034858b2ad85bda4144576b180979305cfabed43780a71934e9f176e476c719f14e37253b231a43d46638ad232989d5f4dd72ec6b75",
+  "@esbuild/linux-ppc64@npm:0.21.5": "69f2ef1d127f48bc14cec479ae1a96dbf5fea651e0a3f148486f73495d2acb91acdaa164cd80648844916f05e7f9f9665a1864dd394e7f9acf96bea70937e6b5",
+  "@esbuild/linux-riscv64@npm:0.21.5": "60c749d87c0f67cc67c5cc0d82aa597b7a807bc52510a16960337433bdbc8fa9f3c46eba98080106c0971e404e2250ca11c441bb4ae5b7a7d78b4095e3a70363",
+  "@esbuild/linux-s390x@npm:0.21.5": "a14ff0484b962b374fd1e4662a53f8dd8999ba39fcf891f15631dfb2802c8d18893d6e366c42d28d55885e5804b7d6252c0e3cee038c241285c9b537ef12b4ae",
+  "@esbuild/linux-x64@npm:0.21.5": "9e5663fcace9c8456e9934a9ed6e7428db4080024eef3bfeaf82d476120bd881382c958be2785463d6b44467b3d3f870d6cce09a9cb37bcef19afeb97814d674",
+  "@esbuild/netbsd-x64@npm:0.21.5": "3cb6115c4557d653c7ad6d2be5b4ed7a688b14d85b7b7108a1a57dda0b2cca3f8ed13560fa6639da8788f860b75eb714a17cfb7ba8f967e93bdf40c9b3a1cde1",
+  "@esbuild/openbsd-x64@npm:0.21.5": "1caf0b502d6e2612ffd3e62589de2b9cd48cd742818746011d437e2d5787df4984f7c17b7a536aa20f12d04e519c859d755a7b57e6db0ed277054bd9c1036e85",
+  "@esbuild/sunos-x64@npm:0.21.5": "676da7301c7c600bb7de2523ecf5d877128da3c125fd8136533f5be38ca15d9f800b2fbbd396ca37d44c5daa51b8124d8a4728bb18245cd2becb3191b897c45a",
+  "@esbuild/win32-arm64@npm:0.21.5": "9b2ab87429efd3c2697dc5c7948ea57b57757b6e4709469e773b73cd5fe4b7fda5912073f4c3bdf9d0346b8f3ae443367a63bcd51de24fb81b9f592712eb3366",
+  "@esbuild/win32-ia32@npm:0.21.5": "c1fe3276507d82202c464cd4809e67e6f151e29ed9de05c32d086dfe30207db15e646911ebc7f50df659891bfee292a25062792c589c2ff769be238c6b5fb8be",
+  "@esbuild/win32-x64@npm:0.21.5": "5d7b28baa9c22684d35ec0515f6d36f8f583f26733c8e84c7f78edf17b8a7d133819267486f2fd66f20ca3a810896f11c3c81106d745040c2f07ade314846bf1",
+  "@rollup/rollup-android-arm-eabi@npm:4.54.0": "80bcfa8dc61cc58090b705672b8bf17e1d13c0efdf358341a8f69113ae4c34c60497ec9d91218291f251ede046c1b7480c01fc874b1420ea531caa1c7d97ce74",
+  "@rollup/rollup-android-arm64@npm:4.54.0": "53e8acda550cb2cd2c15291f7cc5b1a7fd4592005acb590212a06ebff3beef517dcdf334c6c62d0aeabb6083590d3b28f1fa11d9dfde793501419a67808dbf01",
+  "@rollup/rollup-darwin-arm64@npm:4.54.0": "455d5d7518937d6872f68966b7e15613aec68e4177f0347edf362808fe75f1034c57eddc0aaa429457f875e145410421b234a3c17f897d03ec35cac65fd9a4c7",
+  "@rollup/rollup-darwin-x64@npm:4.54.0": "8a86651388b6f0181c988cc76f65818f9c2278501cb8414c9dfea1bcef301b4157a48bb6b39829dcfc68d425e24d0e91fdbeba3eea1390eb9dd71f46b989c783",
+  "@rollup/rollup-freebsd-arm64@npm:4.54.0": "a8dd4141140d7fd2af22a4757406c520fd8e07a89b2618b76471739faad1820c4dbd82bc1eedab35056718857479d50a68676a124dd797344d98f72fbd79cbb4",
+  "@rollup/rollup-freebsd-x64@npm:4.54.0": "9887658ddaaa27018c3367a112aa95b46610c6790d6c6e92da45e162308862e6d17c19c6f96f7de7055bae760b683f45f71987873d924345afe1b83a82bd219a",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.54.0": "0116d9e983714d91582c0aeeebe79b73e6ddcd18a3ced3f769435de9d6b7e5dcd39a74bc49cfe8082a2e307197134a6481522f10d955a35e70de02b0beb9bbea",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.54.0": "fd074267fc825c23940bfd480bb6d4268c310d0dc12c2511d5c8d9fbde2210d79d068de8aac138966b7f9a6669312ac31d45f742c0d9fe252a21f57f8408a7cf",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.54.0": "798068de6be19b645395ae6915451bd7fa7a4f0ae1627ed766769d21b701afb957dfdf49f610867794e3dcadfd8cffaf8a737249889d08f751a800f2efe5f6a0",
+  "@rollup/rollup-linux-arm64-musl@npm:4.54.0": "c840ed39b8628ac59ffb64e99e9378fe7ae134ce1e9bc3b4c5291869f7214826ec856bc304187c25b9df1365af826765b58328d1c0d011c15aaa6e6c22464cce",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.54.0": "9ece9df1f8bb0ffaa67aeb28e7816e909764f71a5fbe8a6381e029fea8cec662bd9e2a1367e20d8a9d4b5dcf29a86ce1ec9f14c072bfe3810473477cd9414268",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.54.0": "796cc33071211cc87dc00e049abc9ace3995762e7ba09124e7cacb8c904d20448b9bddf4d42c8cc5025eedbeb021395d0cb0270dd8cba8ed27d39d2bafc1e68c",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.54.0": "746315fcfe0f78cd6c3a13b9225fdf82ea0df34ed38a5d32902a4aea320508487adab3be7dd8b731ea0f1d0f21e804a47449791a3dfb462da8c5803f40db0aec",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.54.0": "474f6285bd7b9def88d673ad378fc3a074a088bd1fc244350bdbba267854bf87b8ffcfbc79f7b65a6e6d5ef917afd6983a68d1df07e45252b0b6e06783793897",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.54.0": "fd858c7849bdd2c22bdb964538fa9fe7f6d3f6e3f0daad81005ef99826e4011acfb4c133a5547a21db4bb4c281ad687f806a4d71003c9ea1f11fa78c0a77f0ba",
+  "@rollup/rollup-linux-x64-gnu@npm:4.54.0": "6edd8b5f0b9f21e7bd88f62ef2f5637dd28ba3808476c8b4f9eb905388493e7deff35e747d24f78f76de5f47d7fafee5f790f1e6219692dc20b745fe5b2da17a",
+  "@rollup/rollup-linux-x64-musl@npm:4.54.0": "911acef8dd9ba6cb783a226f32da2d409547811928f3060402fdbd6f6bf806f4fab2a00940a54fda0bdb227571dae29d1c6cb4cc1a67d22c31c0730050fd5446",
+  "@rollup/rollup-openharmony-arm64@npm:4.54.0": "227568cee7f50894aaba2edb2e7dea765ff8f3bcb4525cafd826e438bc23129713d2dac9d6afa4e2cd39d2a660399c76aa0e6481c800f39c71e81013f777ab75",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.54.0": "1b3e1bb7b544bcd139eadd7deb33b58c7f0facfb173bb8e2903c4da140749f8bc00a0251f83e1e3714d54667827f8e580b9649d397f45fc0a45a4da5af5ffd06",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.54.0": "c057553eb3c3167bde8e4c8e3c07c594d2abc4e2272cb2c3317934aeb176239219f456bbbb64cc1e1a76b42214a353046e6cd5347e2455f0b9b15660b44b6f2d",
+  "@rollup/rollup-win32-x64-gnu@npm:4.54.0": "175266421a1fa18fd6ff7a8ede562747a0b6891d52a5577d2dd1d1621e3cc67f93a103662e559c40dd0ef3b03399cc9f2238ed54910d20b56e491a58117805e4",
+  "@rollup/rollup-win32-x64-msvc@npm:4.54.0": "7e400692f6fa12f251a97d9e73a0743f9d890afb27f3911a2504e2f28f36b25830f6188e532b6dd0ffafad538e1110d0c51712b2a166b56366f18a6142635214",
+  "@swc/core-darwin-arm64@npm:1.15.47": "cb8b833c26d81938760ffadadea95a377b515113d011d53b3660c41a4954eedafb59d122ab447d7e652ad1042c63648b434ff0eaa74457daacc940f959199a94",
+  "@swc/core-darwin-x64@npm:1.15.47": "1d5ce454b6da84254103884e8f0c3668dcdd6029c85d1e200cc168df6810d5a0d5057e9caa4332c593f9719f69f1c4c0eede6664eff262684276da1d2e52a259",
+  "@swc/core-linux-arm-gnueabihf@npm:1.15.47": "6c713884dfd85386036e6c517b705d186f67ce13b004eca8813a70783616213bb563b842ab854e076c66bdc234422f03127938152e992366bc52310ca94167ab",
+  "@swc/core-linux-arm64-gnu@npm:1.15.47": "e11c3708d486729f1516513fdde6c92d18927f1f42ee14820f7f7d3624bf183bf2d526fb78d8c069a5fce2a3f00c67488cb563c6aa25c2ba454bebca489963e7",
+  "@swc/core-linux-arm64-musl@npm:1.15.47": "7866ab292620db87a99ae369eb3655d2d60d3080cf5ecc1a5f78c5fff98c824e0a8618a069ccdd42e6e2392b09f7f36e0074a1cdc29c4923929eef9b4060ebfc",
+  "@swc/core-linux-ppc64-gnu@npm:1.15.47": "5e0d6689d5deb4c699a640ee2a3252cd83e5bdf464c99ef62f02f17ded888bddde469321b7dfbb060d41316cdd80780d1e4f4f0a88057e3b12f4ee2d3af73d58",
+  "@swc/core-linux-s390x-gnu@npm:1.15.47": "1368eeea809ac2f7c004ae53e8d1e849a918606f82092775a11c3b8f23e48da79080c1648d9fb58c02f97ae832430b8b0d40e467695e9651ca8dc693109149cc",
+  "@swc/core-linux-x64-gnu@npm:1.15.47": "7525736f5f5e593b2e3c796bc45ef55b317929677fcc6ff5be5644a46ae3243f44a26ef736e98026ed3b5ffb7b038b6179e87f9cd060d1dd1d1fccd2a143b2b9",
+  "@swc/core-linux-x64-musl@npm:1.15.47": "d5d500a0a8068bda66b8e1034208983e0c91fbc2a9601e75d9d837c1025643b46a94a4d20771a294f1f49eb6e5b147a9a3624062cf3c58a681ae89d6df13b390",
+  "@swc/core-win32-arm64-msvc@npm:1.15.47": "35463e6a8774fde7fb3f66a82648e6d4effd8e4b07ad3332a6b4918d02eca0017b82b1fc363cb0746cd8099f39dad2183eefe62c51ce0a116dec5167b7293683",
+  "@swc/core-win32-ia32-msvc@npm:1.15.47": "c46d9eece5c648da6c4c522281e26b0c90d53ac98473da34a45d423555b9103528ba918f1fce67f44168022255ce99fd3d7704ca5b952d486dcd91ff0f1ac0f3",
+  "@swc/core-win32-x64-msvc@npm:1.15.47": "aebaae3dd1aa889299e13448309b034b758cce80256d0b912046451847f2f98d8aa0e656dd0f6de5397c3fb9cf79261aa208274a7fbf9e48d049fef350ff4db8",
+  "@tauri-apps/cli-darwin-arm64@npm:2.9.6": "74b13c1b22a59c25dca7005ae141bed40f1e2f491d209cd6a19a4786b967f126996ed70c8da776deea2fd764a060dddbff8df882f5c9266e13bfaf98b74afb7f",
+  "@tauri-apps/cli-darwin-x64@npm:2.9.6": "a030ca4960bf3a2f319a63ec4e3c49ef47844daf76edcadc84f230c07a133de74e54d80804021bd564598a4207d741e6cce89f8e12adaa9c389b90017c1e3663",
+  "@tauri-apps/cli-linux-arm-gnueabihf@npm:2.9.6": "5f00de04ae6ae3dd72570afc887df52c7383ef87f80ec2cc0e0c845602ed82e73d97cf6b1b63791c7ecdde0c1591dad630c92c53beb08ca65492954535429b68",
+  "@tauri-apps/cli-linux-arm64-gnu@npm:2.9.6": "ef63449c40bf68308452f909778be2829b0662c4978042009d6194bea775bf30092d7448a6b5e7e563f6d38f3de8aa79577a45ab7d0ce9148f45502fbaf049d4",
+  "@tauri-apps/cli-linux-arm64-musl@npm:2.9.6": "a9b25a496ec008003c3621f15d05a85143d30a9070c1b1e90dbdfadfa1c2b9584416416a30564d4f51b96bbad06b5ee8ea65bf8b7cc790c4805a2de5cf1a2666",
+  "@tauri-apps/cli-linux-riscv64-gnu@npm:2.9.6": "af0810abb44b65f90e2b172b8ea1ed1afdc105080a1ab71d7ed64295d40653b25043697e3e4a6f236e39f0eb87c2ddd82d98062beb2e37390711f5ff3749ede2",
+  "@tauri-apps/cli-linux-x64-gnu@npm:2.9.6": "eca51615eed10b3e95ebca0d43c1736ee0e3e7a7d95915b780866511b7bbabce46d8eb70971c7e25641f17bf00666340e360cd22ab68fb7bf131bd37f2c7157b",
+  "@tauri-apps/cli-linux-x64-musl@npm:2.9.6": "0cfeb6a68d086e82446afe9d0fcb49e334ed672e235721d7ef2682f81f072005864bee7c2d9d188d60f7d9a559701aa3ef034ec1bfdaa82ab3150a4ac1562dd2",
+  "@tauri-apps/cli-win32-arm64-msvc@npm:2.9.6": "12eccbafc5a2eb032715d8e01143976721fa6ca36c89ee7ea9d32a9033085db14f342394715d642def1b0e2b476167586bbc62f9ab8783ed2cc451054599c437",
+  "@tauri-apps/cli-win32-ia32-msvc@npm:2.9.6": "4bffe07542bba886ea2f243204bc99116fdd83ae2634bbdaed46fc93aa1d4e7cb30c5c64a4000a32476e3ce96f9f46b3aca8b1d7509a20eb84d1e2393b4bc9bb",
+  "@tauri-apps/cli-win32-x64-msvc@npm:2.9.6": "58dfd7d694dd7580273ae539e2d039a22b5177dd17e381d92bcfac3e4b137c88559b036d2261a8662859ce002b33475de451c65915e15c706efe7702c2e5172d"
+}
diff --git a/pkgs/by-name/ei/eigenwallet/monero-sys-system-libs.patch b/pkgs/by-name/ei/eigenwallet/monero-sys-system-libs.patch
new file mode 100644
index 000000000000..0bfb182d6a04
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/monero-sys-system-libs.patch
@@ -0,0 +1,133 @@
+--- a/monero-sys/build.rs
++++ b/monero-sys/build.rs
+@@ -124,51 +124,19 @@
+     // Rerun if the patches directory or any patch files change
+     println!("cargo:rerun-if-changed=patches");
+ 
+-    // Apply embedded patches before building
+-    apply_patches().expect("Failed to apply our patches");
+-
+-    // flush std::out
+-    std::io::stdout().flush().unwrap();
+-    std::io::stderr().flush().unwrap();
+-
+-    let contrib_depends_dir = std::env::current_dir()
+-        .expect("current directory to be accessible")
+-        .join(MONERO_DEPENDS_DIR);
+-
+-    // Use stable location in target/debug/monero-depends to avoid rebuilding deps unnecessarily
+-    let target_dir = find_workspace_target_dir();
+-    let stable_depends_dir = target_dir
+-        .join("debug")
+-        .join("monero-depends")
+-        .join(std::env::var("TARGET").expect("TARGET env var to be present"));
+-
+-    let (contrib_depends_dir, target) =
+-        compile_dependencies(contrib_depends_dir, stable_depends_dir);
++    let target = std::env::var("TARGET").expect("TARGET env var to be present");
+ 
+     // Build with the monero library all dependencies required
+     let mut config = Config::new(MONERO_CPP_DIR);
+ 
+-    let toolchain_file = contrib_depends_dir
+-        .join(format!("{target}/share/toolchain.cmake"))
+-        .display()
+-        .to_string();
+-    config.define("CMAKE_TOOLCHAIN_FILE", toolchain_file.clone());
+-    println!("cargo:debug=Using toolchain file: {toolchain_file}");
+-
+-    let depends_lib_dir = contrib_depends_dir.join(format!("{target}/lib"));
+-
+-    println!(
+-        "cargo:rustc-link-search=native={}",
+-        depends_lib_dir.display()
+-    );
+-
+     let output_directory = config
+         .build_target("wallet_api")
+         // Builds currently fail in Release mode
+         // .define("CMAKE_BUILD_TYPE", "Release")
+         // .define("CMAKE_RELEASE_TYPE", "Release")
+         // Force building static libraries
+-        .define("STATIC", "ON")
++        .define("STATIC", "OFF")
++        .define("MANUAL_SUBMODULES", "ON")
+         .define("BUILD_SHARED_LIBS", "OFF")
+         .define("BUILD_TESTS", "OFF")
+         .define("USE_DEVICE_TREZOR", "OFF")
+@@ -184,17 +152,9 @@
+         .define("USE_DEVICE_LEDGER", "OFF")
+         .define("CMAKE_DISABLE_FIND_PACKAGE_HIDAPI", "ON")
+         .define("GTEST_HAS_ABSL", "OFF")
+-        .define("SODIUM_LIBRARY", "libsodium.a")
+         // Use lightweight crypto library
+         .define("MONERO_WALLET_CRYPTO_LIBRARY", "cn")
+         .define("CMAKE_CROSSCOMPILING", "OFF")
+-        .define(
+-            "SODIUM_INCLUDE_PATH",
+-            contrib_depends_dir
+-                .join(format!("{target}/include"))
+-                .display()
+-                .to_string(),
+-        ) // This is needed for libsodium.a to be found on mingw-w64
+         .build_arg("-Wno-dev") // Disable warnings we can't fix anyway
+         .build_arg(format!(
+             "-j{}",
+@@ -367,12 +327,12 @@
+     println!("cargo:rustc-link-lib=static=mnemonics");
+     println!("cargo:rustc-link-lib=static=rpc_base");
+ 
+-    // Static linking for boost
+-    println!("cargo:rustc-link-lib=static=boost_serialization");
+-    println!("cargo:rustc-link-lib=static=boost_filesystem");
+-    println!("cargo:rustc-link-lib=static=boost_thread");
+-    println!("cargo:rustc-link-lib=static=boost_chrono");
+-    println!("cargo:rustc-link-lib=static=boost_program_options");
++    // Dynamic linking for boost
++    println!("cargo:rustc-link-lib=boost_serialization");
++    println!("cargo:rustc-link-lib=boost_filesystem");
++    println!("cargo:rustc-link-lib=boost_thread");
++    println!("cargo:rustc-link-lib=boost_chrono");
++    println!("cargo:rustc-link-lib=boost_program_options");
+ 
+     if target.contains("w64-mingw32") {
+         println!("cargo:rustc-link-lib=static=boost_locale");
+@@ -383,16 +343,16 @@
+         println!("cargo:rustc-link-arg=-static-libgcc");
+     }
+ 
+-    // Link libsodium statically
+-    println!("cargo:rustc-link-lib=static=sodium");
++    // Link libsodium dynamically
++    println!("cargo:rustc-link-lib=sodium");
+ 
+-    // Link OpenSSL statically
+-    println!("cargo:rustc-link-lib=static=ssl"); // This is OpenSSL (libsll)
+-    println!("cargo:rustc-link-lib=static=crypto"); // This is OpenSSLs crypto library (libcrypto)
+-
+-    // Link unbound statically
+-    println!("cargo:rustc-link-lib=static=unbound");
+-    println!("cargo:rustc-link-lib=static=expat"); // Expat is required by unbound
++    // Link OpenSSL dynamically
++    println!("cargo:rustc-link-lib=ssl"); // This is OpenSSL (libsll)
++    println!("cargo:rustc-link-lib=crypto"); // This is OpenSSLs crypto library (libcrypto)
++
++    // Link unbound dynamically
++    println!("cargo:rustc-link-lib=unbound");
++    println!("cargo:rustc-link-lib=expat"); // Expat is required by unbound
+     // println!("cargo:rustc-link-lib=static=nghttp2");
+     // println!("cargo:rustc-link-lib=static=event");
+ 
+@@ -420,12 +380,6 @@
+         .include("monero/external/easylogging++") // Includes the easylogging++ headers
+         .include("monero/external")
+         .include("monero/contrib/epee/include") // Includes the epee headers for net/http_client.h
+-        .include(
+-            contrib_depends_dir
+-                .join(format!("{target}/include"))
+-                .display()
+-                .to_string(),
+-        )
+         .include(output_directory)
+         .flag("-fPIC") // Position independent code
+         .flag("-Wno-unused-parameter") // Suppress warnings from upstream Monero C++ headers
diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index f5f333f59719..d66f77b933d3 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -1,51 +1,150 @@
 {
   lib,
-  fetchurl,
-  stdenv,
-  dpkg,
-  autoPatchelfHook,
-  cairo,
-  gdk-pixbuf,
-  webkitgtk_4_1,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-tauri,
+  cmake,
+  jq,
+  nodejs,
+  pkg-config,
+  substitute,
+  typeshare,
+  wrapGAppsHook3,
+  yarn-berry_4,
+  boost186,
+  expat,
+  glib-networking,
   gtk3,
+  libsodium,
+  libsoup_3,
+  openssl,
+  unbound,
+  webkitgtk_4_1,
+  zeromq,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eigenwallet";
   version = "4.16.1";
 
-  src = fetchurl {
-    url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/eigenwallet_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-Hw7hlu+4S6V/3KD+c9yeV3u4SsEX4haLaBXk7u3uiws=";
+  src = fetchFromGitHub {
+    owner = "eigenwallet";
+    repo = "core";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-ymaKizCCjY8c8l0g1pEXf2GuBSa1ZMndtq3JuNOl2IA=";
+
+    # Remove after upstream updates to Yarn 4.15
+    # (packageManager in src-gui/package.json)
+    postFetch = ''
+      cd $out
+      patch -p1 < ${
+        (substitute {
+          src = ./yarn-fix.patch;
+          substitutions = [
+            "--replace-fail"
+            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
+            yarn-berry_4.lockfileVersion
+          ];
+        })
+      }
+    '';
+  };
+
+  cargoPatches = [
+    # Use the system CA store instead of compiled-in webpki-roots copies:
+    # electrum-client via OpenSSL, tokio-tungstenite via native-tls, and drop
+    # unused TLS from bdk 0.28 (electrum) and sqlx (SQLite only).
+    # https://github.com/NixOS/nixpkgs/issues/576544
+    ./use-system-ca-store.patch
+  ];
+
+  patches = [
+    ./monero-sys-system-libs.patch
+  ];
+
+  postPatch = ''
+    # libp2p-websocket has no option for system roots, so read SSL_CERT_FILE
+    # or the system bundle instead of webpki-roots
+    patch -d "$cargoDepsCopy"/*/libp2p-websocket-* -p1 \
+      < ${./libp2p-websocket-system-roots.patch}
+
+    # Apply the patches that monero-sys/build.rs embeds, in the same order
+    for p in $(grep -o '"patches/[^"]*\.patch"' monero-sys/build.rs | tr -d '"'); do
+      patch -p1 -d monero-sys/monero < monero-sys/$p
+    done
+
+    # The frontend is built in preBuild, and updater artifacts need a signing key
+    jq '.build.beforeBuildCommand = "" | .bundle.createUpdaterArtifacts = false' \
+      src-tauri/tauri.conf.json > tauri.conf.json.new
+    mv tauri.conf.json.new src-tauri/tauri.conf.json
+  '';
+
+  cargoHash = "sha256-oYala0uBjq+BWJA402p+mw1vEJk/M///cn/EPKpuMso=";
+
+  missingHashes = ./missing-hashes.json;
+  yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
+    src = "${finalAttrs.src}/src-gui";
+    inherit (finalAttrs) missingHashes;
+    hash = "sha256-YUy6khIu8RrbQENErttqxbisIqw7hO3XyPs9rC+oxTk=";
   };
 
   nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
+    cargo-tauri.hook
+    cmake
+    jq
+    nodejs
+    pkg-config
+    # FIXME: typeshare's doctests currently fail with the current rustc
+    (typeshare.overrideAttrs { doCheck = false; })
+    wrapGAppsHook3
+    yarn-berry_4
+    yarn-berry_4.yarnBerryConfigHook
   ];
 
   buildInputs = [
-    cairo
-    gdk-pixbuf
-    webkitgtk_4_1
+    boost186
+    expat
+    glib-networking
     gtk3
+    libsodium
+    libsoup_3
+    openssl
+    unbound
+    webkitgtk_4_1
+    zeromq
   ];
 
-  installPhase = ''
-    runHook preInstall
+  dontUseCmakeConfigure = true;
 
-    mkdir -p $out
-    mv {usr/bin,usr/share} $out
+  dontYarnBerryInstallDeps = true;
+  postConfigure = ''
+    pushd src-gui
+    yarnBerryConfigHook
+    popd
+  '';
 
-    runHook postInstall
+  preBuild = ''
+    pushd src-gui
+    typeshare --lang=typescript --output-file ./src/models/tauriModel.ts \
+      ../swap/src ../monero-rpc-pool/src ../electrum-pool/src ../monero-sys/src \
+      ../swap-core/src ../swap-p2p/src ../monero-oxide-ext/src
+    yarn run build
+    popd
   '';
 
+  buildAndTestSubdir = "src-tauri";
+
+  doCheck = false;
+
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Protocol and desktop application for swapping Monero and Bitcoin";
     homepage = "https://eigenwallet.org";
+    changelog = "https://github.com/eigenwallet/core/blob/${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ JacoMalan1 ];
     license = lib.licenses.gpl3Only;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "unstoppableswap-gui-rs";
   };
diff --git a/pkgs/by-name/ei/eigenwallet/update.sh b/pkgs/by-name/ei/eigenwallet/update.sh
new file mode 100755
index 000000000000..5d3010a50296
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/update.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash cacert cargo coreutils curl diffutils git gnused jq nix nix-update yarn-berry_4.yarn-berry-fetcher
+# shellcheck shell=bash
+
+set -euo pipefail
+
+pkgDir=$(dirname "$(readlink -f "$0")")
+nixpkgs=$(readlink -f "$pkgDir/../../../..")
+attr=eigenwallet
+
+version=${1:-$(curl -sfL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+  https://api.github.com/repos/eigenwallet/core/releases/latest | jq -r .tag_name)}
+
+cd "$nixpkgs"
+
+nix-update "$attr" --version "$version" --src-only
+
+src=$(nix-build -A "$attr.src" --no-out-link)
+
+yarn-berry-fetcher missing-hashes "$src/src-gui/yarn.lock" > "$pkgDir/missing-hashes.json"
+
+work=$(mktemp -d)
+trap 'rm -rf "$work"' EXIT
+
+cp -r --no-preserve=mode "$src" "$work/src"
+cd "$work/src"
+export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
+git init -q
+git add -A
+
+replace() {
+  grep -qF -- "$2" "$1" || {
+    echo "update.sh: '$2' not found in $1, update use-system-ca-store.patch by hand" >&2
+    exit 1
+  }
+  sed -i "s|$(printf '%s' "$2" | sed 's/[][\.*^$|]/\\&/g')|$3|" "$1"
+}
+
+replace Cargo.toml 'bdk = "0.28"' \
+  'bdk = { version = "0.28", default-features = false, features = ["std", "key-value-db"] }'
+for f in bitcoin-wallet/Cargo.toml electrum-pool/Cargo.toml; do
+  replace "$f" 'features = ["use-rustls-ring"]' 'features = ["use-openssl"]'
+done
+replace swap-feed/Cargo.toml 'features = ["rustls-tls"]' 'features = ["native-tls"]'
+for f in swap/Cargo.toml monero-sys/Cargo.toml monero-rpc-pool/Cargo.toml; do
+  replace "$f" '"runtime-tokio-rustls"' '"runtime-tokio"'
+done
+
+CARGO_HOME="$work/cargo-home" cargo metadata --format-version 1 > /dev/null
+
+git diff > "$pkgDir/use-system-ca-store.patch"
+
+cd "$nixpkgs"
+nix-update "$attr" --version skip --subpackage yarnOfflineCache
diff --git a/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch b/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
new file mode 100644
index 000000000000..32b4b765ee2c
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
@@ -0,0 +1,486 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 5af6b5d..01dc8f1 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -832,7 +832,6 @@ dependencies = [
+  "async-trait",
+  "bdk-macros",
+  "bitcoin 0.29.2",
+- "electrum-client 0.12.1",
+  "getrandom 0.2.17",
+  "js-sys",
+  "log",
+@@ -886,7 +885,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "b59a3f7fbe678874fa34354097644a171276e02a49934c13b3d61c54610ddf39"
+ dependencies = [
+  "bdk_core",
+- "electrum-client 0.24.1",
++ "electrum-client",
+ ]
+ 
+ [[package]]
+@@ -2946,24 +2945,6 @@ dependencies = [
+  "serde",
+ ]
+ 
+-[[package]]
+-name = "electrum-client"
+-version = "0.12.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a8e1e1e452aef3ee772d19cc6272ef642f22ce0f4a9fb715ffe98010934e2ae1"
+-dependencies = [
+- "bitcoin 0.29.2",
+- "byteorder",
+- "libc",
+- "log",
+- "rustls 0.20.9",
+- "serde",
+- "serde_json",
+- "webpki 0.22.4",
+- "webpki-roots 0.22.6",
+- "winapi",
+-]
+-
+ [[package]]
+ name = "electrum-client"
+ version = "0.24.1"
+@@ -2974,10 +2955,9 @@ dependencies = [
+  "byteorder",
+  "libc",
+  "log",
+- "rustls 0.23.37",
++ "openssl",
+  "serde",
+  "serde_json",
+- "webpki-roots 0.25.4",
+  "winapi",
+ ]
+ 
+@@ -4473,10 +4453,10 @@ dependencies = [
+  "hyper-util",
+  "log",
+  "rustls 0.23.37",
+- "rustls-native-certs 0.8.3",
++ "rustls-native-certs",
+  "rustls-pki-types",
+  "tokio",
+- "tokio-rustls 0.26.4",
++ "tokio-rustls",
+  "tower-service",
+ ]
+ 
+@@ -5834,7 +5814,7 @@ dependencies = [
+  "thiserror 1.0.69",
+  "tracing",
+  "url",
+- "webpki-roots 0.25.4",
++ "webpki-roots",
+ ]
+ 
+ [[package]]
+@@ -6414,7 +6394,7 @@ dependencies = [
+  "sqlx",
+  "swap-serde",
+  "tokio",
+- "tokio-rustls 0.26.4",
++ "tokio-rustls",
+  "tor-rtcompat",
+  "tower-http",
+  "tracing",
+@@ -6667,10 +6647,10 @@ dependencies = [
+  "libc",
+  "log",
+  "openssl",
+- "openssl-probe 0.2.1",
++ "openssl-probe",
+  "openssl-sys",
+  "schannel",
+- "security-framework 3.7.0",
++ "security-framework",
+  "security-framework-sys",
+  "tempfile",
+ ]
+@@ -7184,12 +7164,6 @@ dependencies = [
+  "syn 2.0.117",
+ ]
+ 
+-[[package]]
+-name = "openssl-probe"
+-version = "0.1.6"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
+-
+ [[package]]
+ name = "openssl-probe"
+ version = "0.2.1"
+@@ -8608,14 +8582,14 @@ dependencies = [
+  "pin-project-lite",
+  "quinn",
+  "rustls 0.23.37",
+- "rustls-native-certs 0.8.3",
++ "rustls-native-certs",
+  "rustls-pki-types",
+  "serde",
+  "serde_json",
+  "serde_urlencoded",
+  "sync_wrapper 1.0.2",
+  "tokio",
+- "tokio-rustls 0.26.4",
++ "tokio-rustls",
+  "tokio-util",
+  "tower",
+  "tower-http",
+@@ -8654,7 +8628,7 @@ dependencies = [
+  "serde_json",
+  "sync_wrapper 1.0.2",
+  "tokio",
+- "tokio-rustls 0.26.4",
++ "tokio-rustls",
+  "tokio-util",
+  "tower",
+  "tower-http",
+@@ -8896,31 +8870,6 @@ dependencies = [
+  "windows-sys 0.61.2",
+ ]
+ 
+-[[package]]
+-name = "rustls"
+-version = "0.19.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "35edb675feee39aec9c99fa5ff985081995a06d594114ae14cbe797ad7b7a6d7"
+-dependencies = [
+- "base64 0.13.1",
+- "log",
+- "ring 0.16.20",
+- "sct 0.6.1",
+- "webpki 0.21.4",
+-]
+-
+-[[package]]
+-name = "rustls"
+-version = "0.20.9"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1b80e3dec595989ea8510028f30c408a4630db12c9cbb8de34203b89d6577e99"
+-dependencies = [
+- "log",
+- "ring 0.16.20",
+- "sct 0.7.1",
+- "webpki 0.22.4",
+-]
+-
+ [[package]]
+ name = "rustls"
+ version = "0.21.12"
+@@ -8930,7 +8879,7 @@ dependencies = [
+  "log",
+  "ring 0.17.14",
+  "rustls-webpki 0.101.7",
+- "sct 0.7.1",
++ "sct",
+ ]
+ 
+ [[package]]
+@@ -8949,28 +8898,16 @@ dependencies = [
+  "zeroize",
+ ]
+ 
+-[[package]]
+-name = "rustls-native-certs"
+-version = "0.5.0"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5a07b7c1885bd8ed3831c289b7870b13ef46fe0e856d288c30d9cc17d75a2092"
+-dependencies = [
+- "openssl-probe 0.1.6",
+- "rustls 0.19.1",
+- "schannel",
+- "security-framework 2.11.1",
+-]
+-
+ [[package]]
+ name = "rustls-native-certs"
+ version = "0.8.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "612460d5f7bea540c490b2b6395d8e34a953e52b491accd6c86c8164c5932a63"
+ dependencies = [
+- "openssl-probe 0.2.1",
++ "openssl-probe",
+  "rustls-pki-types",
+  "schannel",
+- "security-framework 3.7.0",
++ "security-framework",
+ ]
+ 
+ [[package]]
+@@ -9004,10 +8941,10 @@ dependencies = [
+  "log",
+  "once_cell",
+  "rustls 0.23.37",
+- "rustls-native-certs 0.8.3",
++ "rustls-native-certs",
+  "rustls-platform-verifier-android",
+  "rustls-webpki 0.103.10",
+- "security-framework 3.7.0",
++ "security-framework",
+  "security-framework-sys",
+  "webpki-root-certs 0.26.11",
+  "windows-sys 0.59.0",
+@@ -9025,10 +8962,10 @@ dependencies = [
+  "log",
+  "once_cell",
+  "rustls 0.23.37",
+- "rustls-native-certs 0.8.3",
++ "rustls-native-certs",
+  "rustls-platform-verifier-android",
+  "rustls-webpki 0.103.10",
+- "security-framework 3.7.0",
++ "security-framework",
+  "security-framework-sys",
+  "webpki-root-certs 1.0.6",
+  "windows-sys 0.61.2",
+@@ -9227,16 +9164,6 @@ version = "1.0.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d68f2ec51b097e4c1a75b681a8bec621909b5e91f15bb7b840c4f2f7b01148b2"
+ 
+-[[package]]
+-name = "sct"
+-version = "0.6.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b362b83898e0e69f38515b82ee15aa80636befe47c3b6d3d89a911e78fc228ce"
+-dependencies = [
+- "ring 0.16.20",
+- "untrusted 0.7.1",
+-]
+-
+ [[package]]
+ name = "sct"
+ version = "0.7.1"
+@@ -9373,19 +9300,6 @@ dependencies = [
+  "quote",
+ ]
+ 
+-[[package]]
+-name = "security-framework"
+-version = "2.11.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "897b2245f0b511c87893af39b033e5ca9cce68824c4d7e7630b5a1d339658d02"
+-dependencies = [
+- "bitflags 2.11.0",
+- "core-foundation 0.9.4",
+- "core-foundation-sys",
+- "libc",
+- "security-framework-sys",
+-]
+-
+ [[package]]
+ name = "security-framework"
+ version = "3.7.0"
+@@ -10113,8 +10027,6 @@ dependencies = [
+  "once_cell",
+  "paste",
+  "percent-encoding",
+- "rustls 0.21.12",
+- "rustls-pemfile",
+  "serde",
+  "serde_json",
+  "sha2",
+@@ -10125,7 +10037,6 @@ dependencies = [
+  "tokio-stream",
+  "tracing",
+  "url",
+- "webpki-roots 0.25.4",
+ ]
+ 
+ [[package]]
+@@ -11708,17 +11619,6 @@ dependencies = [
+  "tokio",
+ ]
+ 
+-[[package]]
+-name = "tokio-rustls"
+-version = "0.22.0"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "bc6844de72e57df1980054b38be3a9f4702aba4858be64dd700181a8a6d0e1b6"
+-dependencies = [
+- "rustls 0.19.1",
+- "tokio",
+- "webpki 0.21.4",
+-]
+-
+ [[package]]
+ name = "tokio-rustls"
+ version = "0.26.4"
+@@ -11760,13 +11660,11 @@ checksum = "511de3f85caf1c98983545490c3d09685fa8eb634e57eec22bb4db271f46cbd8"
+ dependencies = [
+  "futures-util",
+  "log",
++ "native-tls",
+  "pin-project",
+- "rustls 0.19.1",
+  "tokio",
+- "tokio-rustls 0.22.0",
++ "tokio-native-tls",
+  "tungstenite",
+- "webpki 0.21.4",
+- "webpki-roots 0.21.1",
+ ]
+ 
+ [[package]]
+@@ -13179,14 +13077,12 @@ dependencies = [
+  "http 0.2.12",
+  "httparse",
+  "log",
++ "native-tls",
+  "rand 0.8.5",
+- "rustls 0.19.1",
+- "rustls-native-certs 0.5.0",
+  "sha-1",
+  "thiserror 1.0.69",
+  "url",
+  "utf-8",
+- "webpki 0.21.4",
+ ]
+ 
+ [[package]]
+@@ -13995,26 +13891,6 @@ dependencies = [
+  "system-deps",
+ ]
+ 
+-[[package]]
+-name = "webpki"
+-version = "0.21.4"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b8e38c0608262c46d4a56202ebabdeb094cef7e560ca7a226c6bf055188aa4ea"
+-dependencies = [
+- "ring 0.16.20",
+- "untrusted 0.7.1",
+-]
+-
+-[[package]]
+-name = "webpki"
+-version = "0.22.4"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "ed63aea5ce73d0ff405984102c42de94fc55a6b75765d621c65262469b3c9b53"
+-dependencies = [
+- "ring 0.17.14",
+- "untrusted 0.9.0",
+-]
+-
+ [[package]]
+ name = "webpki-root-certs"
+ version = "0.26.11"
+@@ -14033,24 +13909,6 @@ dependencies = [
+  "rustls-pki-types",
+ ]
+ 
+-[[package]]
+-name = "webpki-roots"
+-version = "0.21.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "aabe153544e473b775453675851ecc86863d2a81d786d741f6b76778f2a48940"
+-dependencies = [
+- "webpki 0.21.4",
+-]
+-
+-[[package]]
+-name = "webpki-roots"
+-version = "0.22.6"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b6c71e40d7d2c34a5106301fb632274ca37242cd0c9d3e64dbece371a40a2d87"
+-dependencies = [
+- "webpki 0.22.4",
+-]
+-
+ [[package]]
+ name = "webpki-roots"
+ version = "0.25.4"
+diff --git a/Cargo.toml b/Cargo.toml
+index 3291217..ae5fcdf 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -32,7 +32,7 @@ members = [
+ 
+ [workspace.dependencies]
+ # Bitcoin Dev Kit
+-bdk = "0.28"
++bdk = { version = "0.28", default-features = false, features = ["std", "key-value-db"] }
+ bdk_chain = "0.23.0"
+ bdk_core = "0.6.0"
+ bdk_electrum = { version = "0.23.0", default-features = false }
+diff --git a/bitcoin-wallet/Cargo.toml b/bitcoin-wallet/Cargo.toml
+index f79793a..852272d 100644
+--- a/bitcoin-wallet/Cargo.toml
++++ b/bitcoin-wallet/Cargo.toml
+@@ -10,7 +10,7 @@ backoff = { workspace = true }
+ bdk = { workspace = true }
+ bdk_chain = { workspace = true }
+ bdk_core = { workspace = true }
+-bdk_electrum = { workspace = true, features = ["use-rustls-ring"] }
++bdk_electrum = { workspace = true, features = ["use-openssl"] }
+ bdk_wallet = { workspace = true, features = ["rusqlite", "test-utils"] }
+ bitcoin = { workspace = true }
+ derive_builder = "0.20.2"
+diff --git a/electrum-pool/Cargo.toml b/electrum-pool/Cargo.toml
+index 61fb96d..1585e29 100644
+--- a/electrum-pool/Cargo.toml
++++ b/electrum-pool/Cargo.toml
+@@ -5,7 +5,7 @@ authors = ["eigenwallet Team <help@unstoppableswap.net>"]
+ edition = "2024"
+ 
+ [dependencies]
+-bdk_electrum = { workspace = true, features = ["use-rustls-ring"] }
++bdk_electrum = { workspace = true, features = ["use-openssl"] }
+ bitcoin = { workspace = true }
+ futures = { workspace = true }
+ once_cell = { workspace = true }
+diff --git a/monero-rpc-pool/Cargo.toml b/monero-rpc-pool/Cargo.toml
+index 4179a0c..f78a0f4 100644
+--- a/monero-rpc-pool/Cargo.toml
++++ b/monero-rpc-pool/Cargo.toml
+@@ -43,7 +43,7 @@ serde_json = { workspace = true }
+ typeshare = { workspace = true }
+ 
+ # Database
+-sqlx = { version = "0.8", features = ["runtime-tokio-rustls", "sqlite", "chrono", "migrate"] }
++sqlx = { version = "0.8", features = ["runtime-tokio", "sqlite", "chrono", "migrate"] }
+ 
+ # Web framework and HTTP
+ axum = { version = "0.8.4", features = ["macros"] }
+diff --git a/monero-sys/Cargo.toml b/monero-sys/Cargo.toml
+index dbfbcf6..b51c8c8 100644
+--- a/monero-sys/Cargo.toml
++++ b/monero-sys/Cargo.toml
+@@ -9,7 +9,7 @@ backoff = { workspace = true }
+ chrono = { version = "0.4", features = ["serde"] }
+ cxx = "1.0.137"
+ serde = { workspace = true }
+-sqlx = { version = "0.8", features = ["sqlite", "runtime-tokio-rustls", "macros", "chrono"] }
++sqlx = { version = "0.8", features = ["sqlite", "runtime-tokio", "macros", "chrono"] }
+ thiserror = "2.0.17"
+ tokio = { workspace = true, features = ["sync", "time", "rt"] }
+ tracing = { workspace = true }
+diff --git a/swap-feed/Cargo.toml b/swap-feed/Cargo.toml
+index cee153f..14db721 100644
+--- a/swap-feed/Cargo.toml
++++ b/swap-feed/Cargo.toml
+@@ -20,7 +20,7 @@ serde = { workspace = true }
+ serde_json = { workspace = true }
+ thiserror = { workspace = true }
+ tokio = { workspace = true }
+-tokio-tungstenite = { version = "0.15", features = ["rustls-tls"] }
++tokio-tungstenite = { version = "0.15", features = ["native-tls"] }
+ tracing = { workspace = true }
+ tracing-subscriber = { workspace = true }
+ url = { workspace = true }
+diff --git a/swap/Cargo.toml b/swap/Cargo.toml
+index 19ef6c0..49bdff4 100644
+--- a/swap/Cargo.toml
++++ b/swap/Cargo.toml
+@@ -118,7 +118,7 @@ strum = { workspace = true, features = ["derive"] }
+ typeshare = { workspace = true }
+ 
+ # Database
+-sqlx = { version = "0.8", features = ["sqlite", "runtime-tokio-rustls"] }
++sqlx = { version = "0.8", features = ["sqlite", "runtime-tokio"] }
+ 
+ [dev-dependencies]
+ bitcoin-harness = { git = "https://github.com/eigenwallet/bitcoin-harness-rs", branch = "master" }
diff --git a/pkgs/by-name/ei/eigenwallet/yarn-fix.patch b/pkgs/by-name/ei/eigenwallet/yarn-fix.patch
new file mode 100644
index 000000000000..4e23316ec3c0
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/yarn-fix.patch
@@ -0,0 +1,24 @@
+diff --git a/src-gui/.yarnrc.yml b/src-gui/.yarnrc.yml
+--- a/src-gui/.yarnrc.yml
++++ b/src-gui/.yarnrc.yml
+@@ -1,3 +1,8 @@
+ nodeLinker: node-modules
+ 
+ npmMinimalAgeGate: 7d
++
++approvedGitRepositories:
++  - "**"
++
++enableScripts: true
+diff --git a/src-gui/yarn.lock b/src-gui/yarn.lock
+--- a/src-gui/yarn.lock
++++ b/src-gui/yarn.lock
+@@ -2,7 +2,7 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
+   cacheKey: 10c0
+ 
+ "@babel/code-frame@npm:^7.0.0, @babel/code-frame@npm:^7.27.1":
