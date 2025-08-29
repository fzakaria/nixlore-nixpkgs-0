From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geph: fix rust E0559
Date: Fri, 29 Aug 2025 12:40:47 +0000
Message-ID: <438248.patch.0927abaf60a2@nixpkgs.nixlore.dev>
In-Reply-To: <438248@nixpkgs.nixlore.dev>
References: <438248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438248/commits/0927abaf60a2e63d9b9a29afe761164cba54a1eb
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Unstable builds do not require patches.
---
 pkgs/by-name/ge/geph/build-fix.patch | 24 ++++++++++++++++++++++++
 pkgs/by-name/ge/geph/package.nix     |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ge/geph/build-fix.patch

diff --git a/pkgs/by-name/ge/geph/build-fix.patch b/pkgs/by-name/ge/geph/build-fix.patch
new file mode 100644
index 000000000000..1371ae9a7046
--- /dev/null
+++ b/pkgs/by-name/ge/geph/build-fix.patch
@@ -0,0 +1,24 @@
+diff --git a/binaries/geph5-broker/src/routes.rs b/binaries/geph5-broker/src/routes.rs
+index 5d8c244..daebc1b 100644
+--- a/binaries/geph5-broker/src/routes.rs
++++ b/binaries/geph5-broker/src/routes.rs
+@@ -82,8 +82,8 @@ pub async fn bridge_to_leaf_route(
+                     )
+                 });
+ 
+-                if let Ok(version) = semver::Version::parse(version) && 
+-                VersionReq::parse(">=0.2.72").unwrap().matches(&version) &&
++                if let Ok(version) = semver::Version::parse(version) {
++                    if VersionReq::parse(">=0.2.72").unwrap().matches(&version) &&
+                 bridge.pool.contains("ovh_de") && // only have one group do this
+                 (
+                     asn == 197207 || // hamrah-e avval
+@@ -94,7 +94,7 @@ pub async fn bridge_to_leaf_route(
+                     return anyhow::Ok(RouteDescriptor::Delay {
+                         milliseconds: delay_ms,
+                         lower: RouteDescriptor::Race(vec![RouteDescriptor::Delay{milliseconds: 10000, lower: meeklike_route!().await?.into()}, tls_route!().await?.into(), sosistab3_route!().await?.into()]).into(),
+-                    })
++                    })}
+                 }
+ 
+                 if asn == 9808 || asn == 56044 || asn == 56047 || asn == 58807 || asn == 56048 || asn == 56040 || asn == 56047 {
diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index 67d47bc8ad16..7317c75f0958 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -35,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-PhLNS6DdCisQ8sOWm1V72UJpLZX4gVNkt1779mmMB1c=";
 
+  patches = [ ./build-fix.patch ];
+
   postPatch = ''
     substituteInPlace binaries/geph5-client/src/vpn/*.sh \
       --replace-fail 'PATH=' 'PATH=${binPath}:'
