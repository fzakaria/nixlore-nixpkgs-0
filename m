From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-release-cli: fix test failing with Go 1.27's encoding/json
Date: Thu, 19 Nov 2026 20:17:53 +0000
Message-ID: <590577.patch.314a91a85c87@nixpkgs.nixlore.dev>
In-Reply-To: <590577@nixpkgs.nixlore.dev>
References: <590577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590577/commits/314a91a85c87e388e81ad815347cf163b85a610d
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a Hydra build failure.

With Go 1.27, encoding/json's v1 API is implemented on top of
encoding/json/v2 (GOEXPERIMENT=jsonv2 is on by default). The v2
implementation builds UnmarshalTypeError messages from a JSON pointer
path, so the error for an array of strings where links are expected went
from

  json: cannot unmarshal string into Go value of type gitlab.Link

to

  json: cannot unmarshal string into .0 of type gitlab.Link

TestAssetMarshaller asserts on the exact old wording and therefore fails
the checkPhase on Hydra (`does not contain "json: cannot unmarshal string
into Go value of type gitlab.Link"`). Upstream is deprecated and has no
newer release, so carry a patch that asserts only on the part of the
message that is stable across both encoding/json implementations.

I considered upgrading `gitlab-release-cli` to a newer version, in case this
is fixed upstream, but Nixpkgs already has the newest version. This package
is actually deprecated; I plan to mark it as obsolete in a separate PR.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 .../fix-go-1.27-json-error-test.patch         | 19 +++++++++++++++++++
 .../by-name/gi/gitlab-release-cli/package.nix |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-release-cli/fix-go-1.27-json-error-test.patch

diff --git a/pkgs/by-name/gi/gitlab-release-cli/fix-go-1.27-json-error-test.patch b/pkgs/by-name/gi/gitlab-release-cli/fix-go-1.27-json-error-test.patch
new file mode 100644
index 000000000000..7884ac9d8c63
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-release-cli/fix-go-1.27-json-error-test.patch
@@ -0,0 +1,19 @@
+Go 1.27 implements encoding/json's v1 API on top of encoding/json/v2,
+which changed UnmarshalTypeError: the error now carries a JSON pointer
+path ("... into .0 of type gitlab.Link") instead of
+"... into Go value of type gitlab.Link".
+
+Assert on the part of the message that is stable across both
+implementations.
+
+--- a/internal/gitlab/asset_marshaller_test.go
++++ b/internal/gitlab/asset_marshaller_test.go
+@@ -98,7 +98,7 @@
+ 			assetLink:             []string{`["fake_asset", "another_fake_asset"]`},
+ 			expectedAssetLength:   0,
+ 			expectedErrorMessage:  `invalid array of assets: "[\"fake_asset\", \"another_fake_asset\"]"`,
+-			expectedOriginalError: "json: cannot unmarshal string into Go value of type gitlab.Link",
++			expectedOriginalError: "of type gitlab.Link",
+ 		},
+ 		"single_and_array_of_assets": {
+ 			assetLink:           []string{`{"name":"asset1", "url":"https://gitlab.com"}`, `[{"name":"asset2", "url":"https://gitlab.com/gitlab-org"}, {"name":"asset3", "url":"https://gitlab.com/gitlab-org/gitlab"}]`, `{"name":"asset4", "url":"https://gitlab.com/gitlab-org/release-cli"}`},
diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
index 0158f6b25078..f9a4d2bdaad1 100644
--- a/pkgs/by-name/gi/gitlab-release-cli/package.nix
+++ b/pkgs/by-name/gi/gitlab-release-cli/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
 
+  patches = [ ./fix-go-1.27-json-error-test.patch ];
+
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Skip failing test
     "-skip TestHTTPSCustomCA"
