From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulse-agent: init at 0.2.3
Date: Thu, 29 Oct 2026 20:31:53 +0000
Message-ID: <580668.patch.1139b0aefbae@nixpkgs.nixlore.dev>
In-Reply-To: <580668@nixpkgs.nixlore.dev>
References: <580668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580668/commits/1139b0aefbaedc508b822990a129d55381d43c41
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulse-agent/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulse-agent/package.nix

diff --git a/pkgs/by-name/pu/pulse-agent/package.nix b/pkgs/by-name/pu/pulse-agent/package.nix
new file mode 100644
index 000000000000..0faac9d014d5
--- /dev/null
+++ b/pkgs/by-name/pu/pulse-agent/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  ookla-speedtest,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pulse-agent";
+  version = "0.2.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    owner = "team-olilo";
+    repo = "pulse-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0Ja8/JTa1ENLXkrZrz861xhoc72IzcpBS8GgD5lwSmg=";
+  };
+
+  cargoHash = "sha256-Hp7pF+K8HfXhdiAOaZB9xWac04g6jl8g9rnSQM3RAEw=";
+
+  buildInputs = [ ookla-speedtest ];
+
+  postInstall = ''
+    mkdir -p $out/usr/lib/systemd/system
+
+    substitute ./systemd/pulse-agent.service $out/usr/lib/systemd/system/pulse-agent.service \
+      --replace /usr/local/bin/pulse-agent $out/bin/pulse-agent
+  '';
+
+  meta = {
+    homepage = "https://gitlab.com/team-olilo/pulse-agent";
+    description = "Personal monitoring agent for Pulse: pings independent reference targets and runs periodic speed tests, reported to your MyPulse dashboard";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jadewilk ];
+    mainProgram = "pulse-agent";
+    platforms = lib.platforms.linux;
+  };
+})
