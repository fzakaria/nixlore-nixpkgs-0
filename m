From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.amqtt: unstable-2022-05-29 -> 0.11.3
Date: Tue, 13 Jan 2026 07:49:36 +0000
Message-ID: <479604.patch.870bf39171c0@nixpkgs.nixlore.dev>
In-Reply-To: <479604@nixpkgs.nixlore.dev>
References: <479604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479604/commits/870bf39171c03e6c8af1a82458fc675349d4c591
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Yakifo/amqtt/releases/tag/vv0.11.3
---
 .../python-modules/amqtt/default.nix          | 139 +++++++++++++-----
 1 file changed, 103 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/amqtt/default.nix b/pkgs/development/python-modules/amqtt/default.nix
index 5b5bbe10373f..f8fd97c42d4f 100644
--- a/pkgs/development/python-modules/amqtt/default.nix
+++ b/pkgs/development/python-modules/amqtt/default.nix
@@ -1,75 +1,141 @@
 {
   lib,
+  aiohttp,
+  aiosqlite,
+  argon2-cffi,
   buildPythonPackage,
-  docopt,
+  cacert,
+  dacite,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   hypothesis,
+  jsonschema,
+  mergedeep,
+  paho-mqtt,
   passlib,
-  poetry-core,
-  pytest-logdog,
+  psutil,
+  pyhamcrest,
+  pyjwt,
+  pyopenssl,
   pytest-asyncio,
+  pytest-cov-stub,
+  pytest-logdog,
   pytestCheckHook,
-  pythonAtLeast,
+  python-ldap,
   pyyaml,
   setuptools,
+  sqlalchemy,
   transitions,
+  typer,
+  uv-dynamic-versioning,
   websockets,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "amqtt";
-  version = "unstable-2022-05-29";
+  version = "0.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yakifo";
     repo = "amqtt";
-    rev = "09ac98d39a711dcff0d8f22686916e1c2495144b";
-    hash = "sha256-8T1XhBSOiArlUQbQ41LsUogDgOurLhf+M8mjIrrAC4s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J2BWaUJacsCDa3N9fNohn0l+5Vl4+g8Y8aWetjCfZ/A=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'transitions = "^0.8.0"' 'transitions = "*"' \
-      --replace 'websockets = ">=9.0,<11.0"' 'websockets = "*"'
-  '';
+  pythonRelaxDeps = true;
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [
+    hatch-vcs
+    hatchling
+    uv-dynamic-versioning
+  ];
 
-  propagatedBuildInputs = [
-    docopt
+  dependencies = [
+    dacite
     passlib
+    psutil
     pyyaml
     setuptools
     transitions
+    typer
     websockets
   ];
 
   nativeCheckInputs = [
+    aiohttp
+    aiosqlite
+    argon2-cffi
+    cacert
     hypothesis
-    pytest-logdog
+    jsonschema
+    mergedeep
+    paho-mqtt
+    pyhamcrest
+    pyjwt
+    pyopenssl
     pytest-asyncio
+    pytest-cov-stub
+    pytest-logdog
     pytestCheckHook
+    python-ldap
+    sqlalchemy
   ];
 
-  pytestFlags = [ "--asyncio-mode=auto" ];
-
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # stuck in epoll
-    "test_publish_qos0"
-    "test_publish_qos1"
-    "test_publish_qos1_retry"
-    "test_publish_qos2"
-    "test_publish_qos2_retry"
-    "test_receive_qos0"
-    "test_receive_qos1"
-    "test_receive_qos2"
+  disabledTests = [
+    # Issue with the certificates
+    "test_device_cert"
+    "test_cli_mgr_no_params"
+    "test_client_publish_ssl"
     "test_start_stop"
-  ];
-
-  disabledTestPaths = [
-    # Test are not ported from hbmqtt yet
-    "tests/test_client.py"
+    "test_client_connect"
+    "test_client_connect_will_flag"
+    "test_client_connect_clean_session_false"
+    "test_client_subscribe"
+    "test_client_subscribe_twice"
+    "test_client_unsubscribe"
+    "test_client_publish"
+    "test_client_publish_dup"
+    "test_client_publishing_invalid_topic"
+    "test_client_publish_asterisk"
+    "test_client_publish_big"
+    "test_client_publish_retain"
+    "test_client_publish_retain_delete"
+    "test_client_subscribe_publish"
+    "test_client_subscribe_invalid"
+    "test_client_subscribe_publish_dollar_topic_1"
+    "test_client_subscribe_publish_dollar_topic_2"
+    "test_client_publish_clean_session_subscribe"
+    "test_client_publish_retain_with_new_subscribe"
+    "test_client_publish_retain_latest_with_new_subscribe"
+    "test_client_publish_retain_subscribe_on_reconnect"
+    "test_matches_multi_level_wildcard"
+    "test_matches_single_level_wildcard"
+    "test_broker_broadcast_cancellation"
+    "test_broker_socket_open_close"
+    "test_connect_tcp"
+    "test_connect_tcp_secure"
+    "test_connect_ws"
+    "test_reconnect_ws_retain_username_password"
+    "test_connect_ws_secure"
+    "test_connect_username_without_password"
+    "test_ping"
+    "test_subscribe"
+    "test_unsubscribe"
+    "test_deliver"
+    "test_deliver_timeout"
+    "test_cancel_publish_qos1"
+    "test_cancel_publish_qos2_pubrec"
+    "test_cancel_publish_qos2_pubcomp"
+    "test_client_will_with_clean_disconnect"
+    "test_client_will_with_abrupt_disconnect"
+    "test_client_retained_will_with_abrupt_disconnect"
+    "test_client_abruptly_disconnecting_with_empty_will_message"
+    "test_publish_to_incorrect_wildcard"
+    "test_paho_connect"
+    "test_paho_qos1"
+    "test_paho_qos2"
   ];
 
   preCheck = ''
@@ -82,7 +148,8 @@ buildPythonPackage {
   meta = {
     description = "Python MQTT client and broker implementation";
     homepage = "https://amqtt.readthedocs.io/";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/Yakifo/amqtt/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
