From: "alexma233" <i@fur.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] composia: init at 0.4.0
Date: Thu, 30 Apr 2026 13:00:33 +0000
Message-ID: <515061.patch.03e5e1cdb948@nixpkgs.nixlore.dev>
In-Reply-To: <515061@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061/commits/03e5e1cdb948eb92fbd0d117f2157f80a7b472e2
X-GitHub-Login: alexma233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composia/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/co/composia/package.nix

diff --git a/pkgs/by-name/co/composia/package.nix b/pkgs/by-name/co/composia/package.nix
new file mode 100644
index 000000000000..682ec44dfdfe
--- /dev/null
+++ b/pkgs/by-name/co/composia/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromForgejo,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "composia";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromForgejo {
+    domain = "forgejo.alexma.top";
+    owner = "alexma233";
+    repo = "composia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K6ZOxZIqHqHrFWtZbCImr7oL2xL8HthUdUuyUazZvJo=";
+  };
+
+  vendorHash = "sha256-UlcjyE6WnHnb0x0yPqpgEoCUD1Rsi/M1IBukp/Z3siI=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [
+    "cmd/composia"
+    "cmd/composia-controller"
+    "cmd/composia-agent"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X forgejo.alexma.top/alexma233/composia/internal/version.Value=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    install -Dm644 packaging/systemd/composia-agent.service "$out/lib/systemd/system/composia-agent.service"
+    install -Dm644 packaging/systemd/composia-controller.service "$out/lib/systemd/system/composia-controller.service"
+    substituteInPlace "$out/lib/systemd/system/composia-agent.service" \
+      --replace-fail /usr/bin/composia-agent "$out/bin/composia-agent"
+    substituteInPlace "$out/lib/systemd/system/composia-controller.service" \
+      --replace-fail /usr/bin/composia-controller "$out/bin/composia-controller"
+
+    installShellCompletion --cmd composia \
+      --bash <("$out/bin/composia" completion bash) \
+      --zsh <("$out/bin/composia" completion zsh) \
+      --fish <("$out/bin/composia" completion fish)
+  '';
+
+  meta = {
+    description = "Self-hosted Docker Compose control plane and CLI";
+    homepage = "https://docs.composia.xyz";
+    changelog = "https://forgejo.alexma.top/alexma233/composia/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ alexma233 ];
+    mainProgram = "composia";
+    platforms = lib.platforms.linux;
+  };
+})
