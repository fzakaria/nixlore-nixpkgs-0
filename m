From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpdris2-rs: init at 1.0.2
Date: Mon, 14 Jul 2025 19:20:08 +0000
Message-ID: <425185.patch.9ab4929950d0@nixpkgs.nixlore.dev>
In-Reply-To: <425185@nixpkgs.nixlore.dev>
References: <425185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425185/commits/9ab4929950d034b780afb037bb22548362afb96a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2-rs/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpdris2-rs/package.nix

diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
new file mode 100644
index 000000000000..1615412a4ad9
--- /dev/null
+++ b/pkgs/by-name/mp/mpdris2-rs/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mpdris2-rs";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "szclsya";
+    repo = "mpdris2-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E9H6bjmWZx35fZo/ZPvJL1w/YQ34pJ7z81YbB5fUZSU=";
+  };
+  cargoHash = "sha256-rA/za8fc2RiURaiijc49y+2QBcS6cDavZQFjVh+7Iow=";
+
+  postPatch = ''
+    substituteInPlace misc/mpdris2-rs.service --replace-fail "/usr/local" "$out"
+  '';
+
+  postInstall = ''
+    install -Dm644 misc/mpdris2-rs.service -t $out/lib/systemd/user
+  '';
+
+  meta = {
+    description = "Exposing MPRIS V2.2 D-Bus interface for MPD";
+    longDescription = ''
+      A lightweight implementation of MPD to D-Bus bridge, which exposes MPD
+      player and playlist information onto MPRIS2 interface so other programs
+      can use this generic interface to retrieve MPD's playback state.
+    '';
+    homepage = "https://github.com/szclsya/mpdris2-rs";
+    changelog = "https://github.com/szclsya/mpdris2-rs/blob/${finalAttrs.src.rev}/Changes.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      acidbong
+    ];
+    mainProgram = "mpdris2-rs";
+  };
+})
