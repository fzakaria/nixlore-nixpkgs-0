From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixosTests.nginx-{mime,proxyprotocol,pubhtml,sso}: move to new structure
Date: Mon, 19 Oct 2026 11:25:34 +0000
Message-ID: <575962.patch.aa0cebfa560c@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/aa0cebfa560ca55cc90fabc9ce77122c42718788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   4 -
 nixos/tests/nginx-mime.nix                    |  24 ---
 .../nginx-proxyprotocol/_.test.nix.cert.pem   |  20 ---
 .../nginx-proxyprotocol/_.test.nix.key.pem    |  27 ---
 nixos/tests/nginx-proxyprotocol/ca.cert.pem   |  20 ---
 nixos/tests/nginx-proxyprotocol/ca.key.pem    |  27 ---
 nixos/tests/nginx-proxyprotocol/default.nix   | 162 -----------------
 .../nginx-proxyprotocol/generate-certs.nix    |  34 ----
 .../nginx-proxyprotocol/snakeoil-certs.nix    |  15 --
 nixos/tests/nginx-pubhtml.nix                 |  24 ---
 nixos/tests/nginx-sso.nix                     |  59 ------
 nixos/tests/nginx/default.nix                 |   4 +
 nixos/tests/nginx/mime.nix                    |  30 ++++
 .../nginx/proxyprotocol/_.test.nix.cert.pem   |  20 +++
 .../nginx/proxyprotocol/_.test.nix.key.pem    |  27 +++
 nixos/tests/nginx/proxyprotocol/ca.cert.pem   |  20 +++
 nixos/tests/nginx/proxyprotocol/ca.key.pem    |  27 +++
 nixos/tests/nginx/proxyprotocol/default.nix   | 168 ++++++++++++++++++
 .../nginx/proxyprotocol/generate-certs.nix    |  34 ++++
 .../nginx/proxyprotocol/snakeoil-certs.nix    |  15 ++
 nixos/tests/nginx/pubhtml.nix                 |  29 +++
 nixos/tests/nginx/sso.nix                     |  65 +++++++
 pkgs/servers/http/nginx/generic.nix           |   7 +-
 23 files changed, 443 insertions(+), 419 deletions(-)
 delete mode 100644 nixos/tests/nginx-mime.nix
 delete mode 100644 nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem
 delete mode 100644 nixos/tests/nginx-proxyprotocol/_.test.nix.key.pem
 delete mode 100644 nixos/tests/nginx-proxyprotocol/ca.cert.pem
 delete mode 100644 nixos/tests/nginx-proxyprotocol/ca.key.pem
 delete mode 100644 nixos/tests/nginx-proxyprotocol/default.nix
 delete mode 100644 nixos/tests/nginx-proxyprotocol/generate-certs.nix
 delete mode 100644 nixos/tests/nginx-proxyprotocol/snakeoil-certs.nix
 delete mode 100644 nixos/tests/nginx-pubhtml.nix
 delete mode 100644 nixos/tests/nginx-sso.nix
 create mode 100644 nixos/tests/nginx/mime.nix
 create mode 100644 nixos/tests/nginx/proxyprotocol/_.test.nix.cert.pem
 create mode 100644 nixos/tests/nginx/proxyprotocol/_.test.nix.key.pem
 create mode 100644 nixos/tests/nginx/proxyprotocol/ca.cert.pem
 create mode 100644 nixos/tests/nginx/proxyprotocol/ca.key.pem
 create mode 100644 nixos/tests/nginx/proxyprotocol/default.nix
 create mode 100644 nixos/tests/nginx/proxyprotocol/generate-certs.nix
 create mode 100644 nixos/tests/nginx/proxyprotocol/snakeoil-certs.nix
 create mode 100644 nixos/tests/nginx/pubhtml.nix
 create mode 100644 nixos/tests/nginx/sso.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7fd732f4690e..72359351677b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1246,10 +1246,6 @@ in
   nghttpx = runTest ./nghttpx.nix;
   nginx = import ./nginx { inherit lib runTest; };
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
-  nginx-mime = runTest ./nginx-mime.nix;
-  nginx-proxyprotocol = runTest ./nginx-proxyprotocol/default.nix;
-  nginx-pubhtml = runTest ./nginx-pubhtml.nix;
-  nginx-sso = runTest ./nginx-sso.nix;
   nginx-variants = import ./nginx-variants.nix { inherit runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nimdow = runTest ./nimdow.nix;
diff --git a/nixos/tests/nginx-mime.nix b/nixos/tests/nginx-mime.nix
deleted file mode 100644
index 9752fc01370b..000000000000
--- a/nixos/tests/nginx-mime.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, pkgs, ... }:
-{
-  name = "nginx-mime";
-  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
-
-  nodes = {
-    server =
-      { pkgs, ... }:
-      {
-        services.nginx = {
-          enable = true;
-          virtualHosts."localhost" = { };
-        };
-      };
-  };
-
-  testScript = ''
-    server.start()
-    server.wait_for_unit("nginx")
-    # Check optimal size of types_hash
-    server.fail("journalctl --unit nginx --grep 'could not build optimal types_hash'")
-    server.shutdown()
-  '';
-}
diff --git a/nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem b/nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem
deleted file mode 100644
index e5cea72610b9..000000000000
--- a/nixos/tests/nginx-proxyprotocol/_.test.nix.cert.pem
+++ /dev/null
@@ -1,20 +0,0 @@
------BEGIN CERTIFICATE-----
-MIIDLjCCAhagAwIBAgIIP2+4GFxOYMgwDQYJKoZIhvcNAQELBQAwIDEeMBwGA1UE
-AxMVbWluaWNhIHJvb3QgY2EgNGU3NTJiMB4XDTIzMDEzMDAzNDExOFoXDTQzMDEz
-MDAzNDExOFowFTETMBEGA1UEAwwKKi50ZXN0Lm5peDCCASIwDQYJKoZIhvcNAQEB
-BQADggEPADCCAQoCggEBAMarJSCzelnzTMT5GMoIKA/MXBNk5j277uI2Gq2MCky/
-DlBpx+tjSsKsz6QLBduKMF8OH5AgjrVAKQAtsVPDseY0Qcyx/5dgJjkdO4on+DFb
-V0SJ3ZhYPKACrqQ1SaoG+Xup37puw7sVR13J7oNvP6fAYRcjYqCiFC7VMjJNG4dR
-251jvWWidSc7v5CYw2AxrngtBgHeQuyG9QCJ1DRH8h6ioV7IeonwReN7noYtTWh8
-NDjGnw9HH2nYMcL91E+DWCxWVmbC9/orvYOT7u0Orho0t1w9BB0/zzcdojwQpMCv
-HahEmFQmdGbWTuI4caBeaDBJVsSwKlTcxLSS4MAZ0c8CAwEAAaN3MHUwDgYDVR0P
-AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB
-Af8EAjAAMB8GA1UdIwQYMBaAFGyXySYI3gL88d7GHnGMU6wpiBf2MBUGA1UdEQQO
-MAyCCioudGVzdC5uaXgwDQYJKoZIhvcNAQELBQADggEBAJ/DpwiLVBgWyozsn++f
-kR4m0dUjnuCgpHo2EMoMZh+9og+OC0vq6WITXHaJytB3aBMxFOUTim3vwxPyWPXX
-/vy+q6jJ6QMLx1J3VIWZdmXsT+qLGbVzL/4gNoaRsLPGO06p3yVjhas+OBFx1Fee
-6kTHb82S/dzBojOJLRRo18CU9yw0FUXOPqN7HF7k2y+Twe6+iwCuCKGSFcvmRjxe
-bWy11C921bTienW0Rmq6ppFWDaUNYP8kKpMN2ViAvc0tyF6wwk5lyOiqCR+pQHJR
-H/J4qSeKDchYLKECuzd6SySz8FW/xPKogQ28zba+DBD86hpqiEJOBzxbrcN3cjUn
-7N4=
------END CERTIFICATE-----
diff --git a/nixos/tests/nginx-proxyprotocol/_.test.nix.key.pem b/nixos/tests/nginx-proxyprotocol/_.test.nix.key.pem
deleted file mode 100644
index ed2b17af0bf6..000000000000
--- a/nixos/tests/nginx-proxyprotocol/_.test.nix.key.pem
+++ /dev/null
@@ -1,27 +0,0 @@
------BEGIN RSA PRIVATE KEY-----
-MIIEpAIBAAKCAQEAxqslILN6WfNMxPkYyggoD8xcE2TmPbvu4jYarYwKTL8OUGnH
-62NKwqzPpAsF24owXw4fkCCOtUApAC2xU8Ox5jRBzLH/l2AmOR07iif4MVtXRInd
-mFg8oAKupDVJqgb5e6nfum7DuxVHXcnug28/p8BhFyNioKIULtUyMk0bh1HbnWO9
-ZaJ1Jzu/kJjDYDGueC0GAd5C7Ib1AInUNEfyHqKhXsh6ifBF43uehi1NaHw0OMaf
-D0cfadgxwv3UT4NYLFZWZsL3+iu9g5Pu7Q6uGjS3XD0EHT/PNx2iPBCkwK8dqESY
-VCZ0ZtZO4jhxoF5oMElWxLAqVNzEtJLgwBnRzwIDAQABAoIBAFuNGOH184cqKJGI
-3RSVJ6kIGtJRKA0A4vfZyPd61nBBhx4lcRyXOCd4LYPCFKP0DZBwWLk5V6pM89gC
-NnqMbxnPsRbcXBVtGJAvWXW0L5rHJfMOuVBwMRfnxIUljVnONv/264PlcUtwZd/h
-o4lsJeBvNg7MnrG5nyVp1+T4RZxYm1P86HLp5zyT+fdj4Cr82b9j6QpxGXEfm1jV
-QA1xr1ZkrV8fgETyaE0TBIKcdt6xNfv1mpI1RE5gaP/YzcCs/mL+G0kMar4l7pO/
-6OHXTvHz+W3G6Xlha7Wq1ADoqYz2K7VoL/OgSQhIxRNujyWR6lir7eladVrKkCzu
-uzFi/HECgYEA0vSNCIK3useSypMPHhYUVNbZ4hbK0WgqSAxfJQtL3nC7KviVMAXj
-IKVR90xuzJB+ih88KCJpH84JH90paMpW0Gq1yEae90bnWa8Nj7ULLS/Zuj0WrelU
-+DEGbx47IUPOtiLBxooxFKyIVhX3hWRwZ0pokSQzbgb5zYnlM6tqZ3cCgYEA8Rb2
-wtt0XmqEQedFacs4fobJoVWMcETjpuxYp0m5Kje/4QkptZIbspXGBgNtPBBRGg51
-AYSu8wYkGEueI77KiFDgY8AAkpOk2MrMVPszjOhUiO1oEfbT6ynOY5RDOuXcY6jo
-8RpSk46VkfVxt6LVmappqcVFtVWcAjdGfXeSLmkCgYAWP7SgMSkvidzxgJEXmzyJ
-th9EuSKq81GCR8vBHG/kBf+3iIAzkGtkBgufCXCmIpc1+hVeJkLwF8rekXTMmIqP
-cLG7bbdWXSQJUW0cuvtyyJkuC0NZFELh6knDbmzOFVi33PKS/gAvLgMzER4J843n
-VvGwXSEPeazfAKwrxuhyAQKBgQCOm5TPYlyNVNhy20h18d2zCivOoPn3luhKXtd5
-7OP4kw2PIYpoesqjcnC2MeS1eLlgfli70y5hVqqXLHOYlUzcIWr51iMAkREbo6oG
-QqkVmoAWlsfOiICGRC5vPM4f0sPwt4NCyt05p0fWFKd1hn5u7Ryfba90OfWUYfny
-UX5IsQKBgQCswer4Qc3UepkiYxGwSTxgIh4kYlmamU2I00Kar4uFAr9JsCbk98f0
-kaCUNZjrrvTwgRmdhwcpMDiMW/F4QkNk0I2unHcoAvzNop6c22VhHJU2XJhrQ57h
-n1iPiw0NLXiA4RQwMUMjtt3nqlpLOTXGtsF8TmpWPcAN2QcTxOutzw==
------END RSA PRIVATE KEY-----
diff --git a/nixos/tests/nginx-proxyprotocol/ca.cert.pem b/nixos/tests/nginx-proxyprotocol/ca.cert.pem
deleted file mode 100644
index c0b2cc8f3df2..000000000000
--- a/nixos/tests/nginx-proxyprotocol/ca.cert.pem
+++ /dev/null
@@ -1,20 +0,0 @@
------BEGIN CERTIFICATE-----
-MIIDSzCCAjOgAwIBAgIITnUr3xFw4oEwDQYJKoZIhvcNAQELBQAwIDEeMBwGA1UE
-AxMVbWluaWNhIHJvb3QgY2EgNGU3NTJiMCAXDTIzMDEzMDAzNDExOFoYDzIxMjMw
-MTMwMDM0MTE4WjAgMR4wHAYDVQQDExVtaW5pY2Egcm9vdCBjYSA0ZTc1MmIwggEi
-MA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC1SrJT9k3zXIXApEyL5UDlw7F6
-MMOqE5d+8ZwMccHbEKLu0ssNRY+j31tnNYQ/r5iCNeNgUZccKBgzdU0ysyw5n4tw
-0y+MTD9fCfUXYcc8pJRPRolo6zxYO9W7WJr0nfJZ+p7zFRAjRCmzXdnZjKz0EGcg
-x9mHwn//3SuLt1ItK1n3aZ6im9NlcVtunDe3lCSL0tRgy7wDGNvWDZMO49jk4AFU
-BlMqScuiNpUzYgCxNaaGMuH3M0f0YyRAxSs6FWewLtqTIaVql7HL+3PcGAhvlKEZ
-fvfaf80F9aWI88sbEddTA0s5837zEoDwGpZl3K5sPU/O3MVEHIhAY5ICG0IBAgMB
-AAGjgYYwgYMwDgYDVR0PAQH/BAQDAgKEMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggr
-BgEFBQcDAjASBgNVHRMBAf8ECDAGAQH/AgEAMB0GA1UdDgQWBBRsl8kmCN4C/PHe
-xh5xjFOsKYgX9jAfBgNVHSMEGDAWgBRsl8kmCN4C/PHexh5xjFOsKYgX9jANBgkq
-hkiG9w0BAQsFAAOCAQEAmvgpU+q+TBbz+9Y2rdiIeTfeDXtMNPf+nKI3zxYztRGC
-MoKP6jCQaFSQra4BVumFLV38DoqR1pOV1ojkiyO5c/9Iym/1Wmm8LeqgsHNqSgyS
-C7wvBcb/N9PzIBQFq/RiboDoC7bqK/0zQguCmBtGceH+AVpQyfXM+P78B1EkHozu
-67igP8GfouPp2s4Vd5P2XGkA6vMgYCtFEnCbtmmo7C8B+ymhD/D9axpMKQ1OaBg9
-jfqLOlk+Rc2nYZuaDjnUmlTkYjC6EwCNe9weYkSJgQ9QzoGJLIRARsdQdsp3C2fZ
-l2UZKkDJ2GPrrc+TdaGXZTYi0uMmvQsEKZXtqAzorQ==
------END CERTIFICATE-----
diff --git a/nixos/tests/nginx-proxyprotocol/ca.key.pem b/nixos/tests/nginx-proxyprotocol/ca.key.pem
deleted file mode 100644
index 717948f5b879..000000000000
--- a/nixos/tests/nginx-proxyprotocol/ca.key.pem
+++ /dev/null
@@ -1,27 +0,0 @@
------BEGIN RSA PRIVATE KEY-----
-MIIEpQIBAAKCAQEAtUqyU/ZN81yFwKRMi+VA5cOxejDDqhOXfvGcDHHB2xCi7tLL
-DUWPo99bZzWEP6+YgjXjYFGXHCgYM3VNMrMsOZ+LcNMvjEw/Xwn1F2HHPKSUT0aJ
-aOs8WDvVu1ia9J3yWfqe8xUQI0Qps13Z2Yys9BBnIMfZh8J//90ri7dSLStZ92me
-opvTZXFbbpw3t5Qki9LUYMu8Axjb1g2TDuPY5OABVAZTKknLojaVM2IAsTWmhjLh
-9zNH9GMkQMUrOhVnsC7akyGlapexy/tz3BgIb5ShGX732n/NBfWliPPLGxHXUwNL
-OfN+8xKA8BqWZdyubD1PztzFRByIQGOSAhtCAQIDAQABAoIBAQCLeAWs1kWtvTYg
-t8UzspC0slItAKrmgt//hvxYDoPmdewC8yPG+AbDOSfmRKOTIxGeyro79UjdHnNP
-0yQqpvCU/AqYJ7/inR37jXuCG3TdUHfQbSF1F9N6xb1tvYKoQYKaelYiB8g8eUnj
-dYYM+U5tDNlpvJW6/YTfYFUJzWRo3i8jj5lhbkjcJDvdOhVxMXNXJgJAymu1KysE
-N1da2l4fzmuoN82wFE9KMyYSn+LOLWBReQQmXHZPP+2LjRIVrWoFoV49k2Ylp9tH
-yeaFx1Ya/wVx3PRnSW+zebWDcc0bAua9XU3Fi42yRq5iXOyoXHyefDfJoId7+GAO
-IF2qRw9hAoGBAM1O1l4ceOEDsEBh7HWTvmfwVfkXgT6VHeI6LGEjb88FApXgT+wT
-1s1IWVVOigLl9OKQbrjqlg9xgzrPDHYRwu5/Oz3X2WaH6wlF+d+okoqls6sCEAeo
-GfzF3sKOHQyIYjttCXE5G38uhIgVFFFfK97AbUiY8egYBr0zjVXK7xINAoGBAOIN
-1pDBFBQIoKj64opm/G9lJBLUpWLBFdWXhXS6q2jNsdY1mLMRmu/RBaKSfGz7W1a/
-a2WBedjcnTWJ/84tBsn4Qj5tLl8xkcXiN/pslWzg724ZnVsbyxM9KvAdXAma3F0g
-2EsYq8mhvbAEkpE+aoM6jwOJBnMhTRZrNMKN2lbFAoGAHmZWB4lfvLG3H1FgmehO
-gUVs9X0tff7GdgD3IUsF+zlasKaOLv6hB7R2xdLjTJqQMBwCyQ6zOYYtUD/oMHNg
-0b+1HesgHbZybuUVorBrQmxWtjOP/BJABtWlrlkso/Zt1S7H/yPdlm9k4GF+qK3W
-6RzFEcLTzvH/zXQcsV9jFuECgYEAhaX+1KiC0XFkY2OpaoCHAOlAUa3NdjyIRzcF
-XUU8MINkgCxB8qUXAHCJL1wCGoDluL0FpwbM3m1YuR200tYGLIUNzVDJ2Ng6wk8E
-H5fxJGU8ydB1Gzescdx5NWt2Tet0G89ecc/NSTHKL3YUnbDUUm/dvA5YdNscc4PA
-tsIdc60CgYEArvU1MwqGQUTDKUmaM2t3qm70fbwmOViHfyTWpn4aAQR3sK16iJMm
-V+dka62L/VYs5CIbzXvCioyugUMZGJi/zIwrViRzqJQbNnPADAW4lG88UxXqHHAH
-q33ivjgd9omGFb37saKOmR44KmjUIDvSIZF4W3EPwAMEyl5mM31Ryns=
------END RSA PRIVATE KEY-----
diff --git a/nixos/tests/nginx-proxyprotocol/default.nix b/nixos/tests/nginx-proxyprotocol/default.nix
deleted file mode 100644
index fcab36192c86..000000000000
--- a/nixos/tests/nginx-proxyprotocol/default.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-let
-  certs = import ./snakeoil-certs.nix;
-in
-{ pkgs, ... }:
-{
-  name = "nginx-proxyprotocol";
-
-  meta = {
-    maintainers = with pkgs.lib.maintainers; [ raitobezarius ];
-  };
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        environment.systemPackages = [ pkgs.netcat ];
-        security.pki.certificateFiles = [
-          certs.ca.cert
-        ];
-
-        networking.extraHosts = ''
-          127.0.0.5 proxy.test.nix
-          127.0.0.5 noproxy.test.nix
-          127.0.0.3 direct-nossl.test.nix
-          127.0.0.4 unsecure-nossl.test.nix
-          127.0.0.2 direct-noproxy.test.nix
-          127.0.0.1 direct-proxy.test.nix
-        '';
-        services.nginx = {
-          enable = true;
-          defaultListen = [
-            {
-              addr = "127.0.0.1";
-              proxyProtocol = true;
-              ssl = true;
-            }
-            { addr = "127.0.0.2"; }
-            {
-              addr = "127.0.0.3";
-              ssl = false;
-            }
-            {
-              addr = "127.0.0.4";
-              ssl = false;
-              proxyProtocol = true;
-            }
-          ];
-          commonHttpConfig = ''
-            log_format pcombined '(proxy_protocol=$proxy_protocol_addr) - (remote_addr=$remote_addr) - (realip=$realip_remote_addr) - (upstream=) - (remote_user=$remote_user) [$time_local] '
-                          '"$request" $status $body_bytes_sent '
-                          '"$http_referer" "$http_user_agent"';
-            access_log /var/log/nginx/access.log pcombined;
-            error_log /var/log/nginx/error.log;
-          '';
-          virtualHosts =
-            let
-              commonConfig = {
-                locations."/".return = "200 '$remote_addr'";
-                extraConfig = ''
-                  set_real_ip_from 127.0.0.5/32;
-                  real_ip_header proxy_protocol;
-                '';
-              };
-            in
-            {
-              "*.test.nix" = commonConfig // {
-                sslCertificate = certs."*.test.nix".cert;
-                sslCertificateKey = certs."*.test.nix".key;
-                forceSSL = true;
-              };
-              "direct-nossl.test.nix" = commonConfig;
-              "unsecure-nossl.test.nix" = commonConfig // {
-                extraConfig = ''
-                  real_ip_header proxy_protocol;
-                '';
-              };
-            };
-        };
-
-        services.sniproxy = {
-          enable = true;
-          config = ''
-            error_log {
-              syslog daemon
-            }
-            access_log {
-              syslog daemon
-            }
-            listener 127.0.0.5:443 {
-              protocol tls
-              source 127.0.0.5
-            }
-            table {
-              ^proxy\.test\.nix$   127.0.0.1 proxy_protocol
-              ^noproxy\.test\.nix$ 127.0.0.2
-            }
-          '';
-        };
-      };
-  };
-
-  testScript = ''
-    def check_origin_ip(src_ip: str, dst_url: str, failure: bool = False, proxy_protocol: bool = False, expected_ip: str | None = None):
-      check = webserver.fail if failure else webserver.succeed
-      if expected_ip is None:
-        expected_ip = src_ip
-
-      return check(f"curl {'--haproxy-protocol' if proxy_protocol else '''} --interface {src_ip} --fail -L {dst_url} | grep '{expected_ip}'")
-
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_unit("sniproxy")
-    # This should be closed by virtue of ssl = true;
-    webserver.wait_for_closed_port(80, "127.0.0.1")
-    # This should be open by virtue of no explicit ssl
-    webserver.wait_for_open_port(80, "127.0.0.2")
-    # This should be open by virtue of ssl = true;
-    webserver.wait_for_open_port(443, "127.0.0.1")
-    # This should be open by virtue of no explicit ssl
-    webserver.wait_for_open_port(443, "127.0.0.2")
-    # This should be open by sniproxy
-    webserver.wait_for_open_port(443, "127.0.0.5")
-    # This should be closed by sniproxy
-    webserver.wait_for_closed_port(80, "127.0.0.5")
-
-    # Sanity checks for the NGINX module
-    # direct-HTTP connection to NGINX without TLS, this checks that ssl = false; works well.
-    check_origin_ip("127.0.0.10", "http://direct-nossl.test.nix/")
-    # webserver.execute("openssl s_client -showcerts -connect direct-noproxy.test.nix:443")
-    # direct-HTTP connection to NGINX with TLS
-    check_origin_ip("127.0.0.10", "http://direct-noproxy.test.nix/")
-    check_origin_ip("127.0.0.10", "https://direct-noproxy.test.nix/")
-    # Well, sniproxy is not listening on 80 and cannot redirect
-    check_origin_ip("127.0.0.10", "http://proxy.test.nix/", failure=True)
-    check_origin_ip("127.0.0.10", "http://noproxy.test.nix/", failure=True)
-
-    # Actual PROXY protocol related tests
-    # Connecting through sniproxy should passthrough the originating IP address.
-    check_origin_ip("127.0.0.10", "https://proxy.test.nix/")
-    # Connecting through sniproxy to a non-PROXY protocol enabled listener should not pass the originating IP address.
-    check_origin_ip("127.0.0.10", "https://noproxy.test.nix/", expected_ip="127.0.0.5")
-
-    # Attack tests against spoofing
-    # Let's try to spoof our IP address by connecting direct-y to the PROXY protocol listener.
-    # FIXME(RaitoBezarius): rewrite it using Python + (Scapy|something else) as this is too much broken unfortunately.
-    # Or wait for upstream curl patch.
-    # def generate_attacker_request(original_ip: str, target_ip: str, dst_url: str):
-    #     return f"""PROXY TCP4 {original_ip} {target_ip} 80 80
-    #     GET / HTTP/1.1
-    #     Host: {dst_url}
-
-    #     """
-    # def spoof(original_ip: str, target_ip: str, dst_url: str, tls: bool = False, expect_failure: bool = True):
-    #   method = webserver.fail if expect_failure else webserver.succeed
-    #   port = 443 if tls else 80
-    #   print(webserver.execute(f"cat <<EOF | nc {target_ip} {port}\n{generate_attacker_request(original_ip, target_ip, dst_url)}\nEOF"))
-    #   return method(f"cat <<EOF | nc {target_ip} {port} | grep {original_ip}\n{generate_attacker_request(original_ip, target_ip, dst_url)}\nEOF")
-
-    # check_origin_ip("127.0.0.10", "http://unsecure-nossl.test.nix", proxy_protocol=True)
-    # spoof("1.1.1.1", "127.0.0.4", "direct-nossl.test.nix")
-    # spoof("1.1.1.1", "127.0.0.4", "unsecure-nossl.test.nix", expect_failure=False)
-  '';
-}
diff --git a/nixos/tests/nginx-proxyprotocol/generate-certs.nix b/nixos/tests/nginx-proxyprotocol/generate-certs.nix
deleted file mode 100644
index c8e6a5dc3121..000000000000
--- a/nixos/tests/nginx-proxyprotocol/generate-certs.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-# Minica can provide a CA key and cert, plus a key
-# and cert for our fake CA server's Web Front End (WFE).
-{
-  pkgs ? import <nixpkgs> { },
-  minica ? pkgs.minica,
-  runCommandCC ? pkgs.runCommandCC,
-}:
-let
-  conf = import ./snakeoil-certs.nix;
-  domain = conf.domain;
-  domainSanitized = pkgs.lib.replaceStrings [ "*" ] [ "_" ] domain;
-in
-runCommandCC "generate-tests-certs"
-  {
-    buildInputs = [
-      (minica.overrideAttrs (old: {
-        postPatch = ''
-          sed -i 's_NotAfter: time.Now().AddDate(2, 0, 30),_NotAfter: time.Now().AddDate(20, 0, 0),_' main.go
-        '';
-      }))
-    ];
-
-  }
-  ''
-    minica \
-      --ca-key ca.key.pem \
-      --ca-cert ca.cert.pem \
-      --domains "${domain}"
-
-    mkdir -p $out
-    mv ca.*.pem $out/
-    mv ${domainSanitized}/key.pem $out/${domainSanitized}.key.pem
-    mv ${domainSanitized}/cert.pem $out/${domainSanitized}.cert.pem
-  ''
diff --git a/nixos/tests/nginx-proxyprotocol/snakeoil-certs.nix b/nixos/tests/nginx-proxyprotocol/snakeoil-certs.nix
deleted file mode 100644
index 3468c2c041a8..000000000000
--- a/nixos/tests/nginx-proxyprotocol/snakeoil-certs.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-let
-  domain = "*.test.nix";
-  domainSanitized = "_.test.nix";
-in
-{
-  inherit domain;
-  ca = {
-    cert = ./ca.cert.pem;
-    key = ./ca.key.pem;
-  };
-  "${domain}" = {
-    cert = ./. + "/${domainSanitized}.cert.pem";
-    key = ./. + "/${domainSanitized}.key.pem";
-  };
-}
diff --git a/nixos/tests/nginx-pubhtml.nix b/nixos/tests/nginx-pubhtml.nix
deleted file mode 100644
index a8eb87ab3db4..000000000000
--- a/nixos/tests/nginx-pubhtml.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ ... }:
-{
-  name = "nginx-pubhtml";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      systemd.services.nginx.serviceConfig.ProtectHome = "read-only";
-      services.nginx.enable = true;
-      services.nginx.virtualHosts.localhost = {
-        locations."~ ^/\\~([a-z0-9_]+)(/.*)?$".alias = "/home/$1/public_html$2";
-      };
-      users.users.foo.isNormalUser = true;
-    };
-
-  testScript = ''
-    machine.wait_for_unit("nginx")
-    machine.wait_for_open_port(80)
-    machine.succeed("chmod 0711 /home/foo")
-    machine.succeed("su -c 'mkdir -p /home/foo/public_html' foo")
-    machine.succeed("su -c 'echo bar > /home/foo/public_html/bar.txt' foo")
-    machine.succeed('test "$(curl -fvvv http://localhost/~foo/bar.txt)" = bar')
-  '';
-}
diff --git a/nixos/tests/nginx-sso.nix b/nixos/tests/nginx-sso.nix
deleted file mode 100644
index 9926b61ae6a8..000000000000
--- a/nixos/tests/nginx-sso.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "nginx-sso";
-  meta = {
-    maintainers = with pkgs.lib.maintainers; [ ambroisie ];
-  };
-
-  nodes.machine = {
-    services.nginx.sso = {
-      enable = true;
-      configuration = {
-        listen = {
-          addr = "127.0.0.1";
-          port = 8080;
-        };
-
-        providers.token.tokens = {
-          myuser = {
-            _secret = pkgs.writeText "secret-token" "MyToken";
-          };
-        };
-
-        acl = {
-          rule_sets = [
-            {
-              rules = [
-                {
-                  field = "x-application";
-                  equals = "MyApp";
-                }
-              ];
-              allow = [ "myuser" ];
-            }
-          ];
-        };
-      };
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    machine.wait_for_unit("nginx-sso.service")
-    machine.wait_for_open_port(8080)
-
-    with subtest("No valid user -> 401"):
-        machine.fail("curl -sSf http://localhost:8080/auth")
-
-    with subtest("Valid user but no matching ACL -> 403"):
-        machine.fail(
-            "curl -sSf -H 'Authorization: Token MyToken' http://localhost:8080/auth"
-        )
-
-    with subtest("Valid user and matching ACL -> 200"):
-        machine.succeed(
-            "curl -sSf -H 'Authorization: Token MyToken' -H 'X-Application: MyApp' http://localhost:8080/auth"
-        )
-  '';
-}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index 91a0c8daa4cf..38e761dd2364 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -23,10 +23,14 @@ recurseIntoAttrs (
       dynamic-modules = ./dynamic-modules.nix;
       grpc-error-pages = ./grpc-error-pages.nix;
       lua = ./lua.nix;
+      mime = ./mime.nix;
       modsecurity = ./modsecurity.nix;
       moreheaders = ./moreheaders.nix;
       njs = ./njs.nix;
       otel = ./otel.nix;
+      proxyprotocol = ./proxyprotocol;
+      pubhtml = ./pubhtml.nix;
+      sso = ./sso.nix;
       status-page = ./status-page.nix;
       tmpdir = ./tmpdir.nix;
       unix-socket = ./unix-socket.nix;
diff --git a/nixos/tests/nginx/mime.nix b/nixos/tests/nginx/mime.nix
new file mode 100644
index 000000000000..333ea3c0214c
--- /dev/null
+++ b/nixos/tests/nginx/mime.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-mime-${name}";
+  meta.maintainers = with lib.maintainers; [ izorkin ];
+
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+          virtualHosts."localhost" = { };
+        };
+      };
+  };
+
+  testScript = ''
+    server.start()
+    server.wait_for_unit("nginx")
+    # Check optimal size of types_hash
+    server.fail("journalctl --unit nginx --grep 'could not build optimal types_hash'")
+    server.shutdown()
+  '';
+}
diff --git a/nixos/tests/nginx/proxyprotocol/_.test.nix.cert.pem b/nixos/tests/nginx/proxyprotocol/_.test.nix.cert.pem
new file mode 100644
index 000000000000..e5cea72610b9
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/_.test.nix.cert.pem
@@ -0,0 +1,20 @@
+-----BEGIN CERTIFICATE-----
+MIIDLjCCAhagAwIBAgIIP2+4GFxOYMgwDQYJKoZIhvcNAQELBQAwIDEeMBwGA1UE
+AxMVbWluaWNhIHJvb3QgY2EgNGU3NTJiMB4XDTIzMDEzMDAzNDExOFoXDTQzMDEz
+MDAzNDExOFowFTETMBEGA1UEAwwKKi50ZXN0Lm5peDCCASIwDQYJKoZIhvcNAQEB
+BQADggEPADCCAQoCggEBAMarJSCzelnzTMT5GMoIKA/MXBNk5j277uI2Gq2MCky/
+DlBpx+tjSsKsz6QLBduKMF8OH5AgjrVAKQAtsVPDseY0Qcyx/5dgJjkdO4on+DFb
+V0SJ3ZhYPKACrqQ1SaoG+Xup37puw7sVR13J7oNvP6fAYRcjYqCiFC7VMjJNG4dR
+251jvWWidSc7v5CYw2AxrngtBgHeQuyG9QCJ1DRH8h6ioV7IeonwReN7noYtTWh8
+NDjGnw9HH2nYMcL91E+DWCxWVmbC9/orvYOT7u0Orho0t1w9BB0/zzcdojwQpMCv
+HahEmFQmdGbWTuI4caBeaDBJVsSwKlTcxLSS4MAZ0c8CAwEAAaN3MHUwDgYDVR0P
+AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB
+Af8EAjAAMB8GA1UdIwQYMBaAFGyXySYI3gL88d7GHnGMU6wpiBf2MBUGA1UdEQQO
+MAyCCioudGVzdC5uaXgwDQYJKoZIhvcNAQELBQADggEBAJ/DpwiLVBgWyozsn++f
+kR4m0dUjnuCgpHo2EMoMZh+9og+OC0vq6WITXHaJytB3aBMxFOUTim3vwxPyWPXX
+/vy+q6jJ6QMLx1J3VIWZdmXsT+qLGbVzL/4gNoaRsLPGO06p3yVjhas+OBFx1Fee
+6kTHb82S/dzBojOJLRRo18CU9yw0FUXOPqN7HF7k2y+Twe6+iwCuCKGSFcvmRjxe
+bWy11C921bTienW0Rmq6ppFWDaUNYP8kKpMN2ViAvc0tyF6wwk5lyOiqCR+pQHJR
+H/J4qSeKDchYLKECuzd6SySz8FW/xPKogQ28zba+DBD86hpqiEJOBzxbrcN3cjUn
+7N4=
+-----END CERTIFICATE-----
diff --git a/nixos/tests/nginx/proxyprotocol/_.test.nix.key.pem b/nixos/tests/nginx/proxyprotocol/_.test.nix.key.pem
new file mode 100644
index 000000000000..ed2b17af0bf6
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/_.test.nix.key.pem
@@ -0,0 +1,27 @@
+-----BEGIN RSA PRIVATE KEY-----
+MIIEpAIBAAKCAQEAxqslILN6WfNMxPkYyggoD8xcE2TmPbvu4jYarYwKTL8OUGnH
+62NKwqzPpAsF24owXw4fkCCOtUApAC2xU8Ox5jRBzLH/l2AmOR07iif4MVtXRInd
+mFg8oAKupDVJqgb5e6nfum7DuxVHXcnug28/p8BhFyNioKIULtUyMk0bh1HbnWO9
+ZaJ1Jzu/kJjDYDGueC0GAd5C7Ib1AInUNEfyHqKhXsh6ifBF43uehi1NaHw0OMaf
+D0cfadgxwv3UT4NYLFZWZsL3+iu9g5Pu7Q6uGjS3XD0EHT/PNx2iPBCkwK8dqESY
+VCZ0ZtZO4jhxoF5oMElWxLAqVNzEtJLgwBnRzwIDAQABAoIBAFuNGOH184cqKJGI
+3RSVJ6kIGtJRKA0A4vfZyPd61nBBhx4lcRyXOCd4LYPCFKP0DZBwWLk5V6pM89gC
+NnqMbxnPsRbcXBVtGJAvWXW0L5rHJfMOuVBwMRfnxIUljVnONv/264PlcUtwZd/h
+o4lsJeBvNg7MnrG5nyVp1+T4RZxYm1P86HLp5zyT+fdj4Cr82b9j6QpxGXEfm1jV
+QA1xr1ZkrV8fgETyaE0TBIKcdt6xNfv1mpI1RE5gaP/YzcCs/mL+G0kMar4l7pO/
+6OHXTvHz+W3G6Xlha7Wq1ADoqYz2K7VoL/OgSQhIxRNujyWR6lir7eladVrKkCzu
+uzFi/HECgYEA0vSNCIK3useSypMPHhYUVNbZ4hbK0WgqSAxfJQtL3nC7KviVMAXj
+IKVR90xuzJB+ih88KCJpH84JH90paMpW0Gq1yEae90bnWa8Nj7ULLS/Zuj0WrelU
++DEGbx47IUPOtiLBxooxFKyIVhX3hWRwZ0pokSQzbgb5zYnlM6tqZ3cCgYEA8Rb2
+wtt0XmqEQedFacs4fobJoVWMcETjpuxYp0m5Kje/4QkptZIbspXGBgNtPBBRGg51
+AYSu8wYkGEueI77KiFDgY8AAkpOk2MrMVPszjOhUiO1oEfbT6ynOY5RDOuXcY6jo
+8RpSk46VkfVxt6LVmappqcVFtVWcAjdGfXeSLmkCgYAWP7SgMSkvidzxgJEXmzyJ
+th9EuSKq81GCR8vBHG/kBf+3iIAzkGtkBgufCXCmIpc1+hVeJkLwF8rekXTMmIqP
+cLG7bbdWXSQJUW0cuvtyyJkuC0NZFELh6knDbmzOFVi33PKS/gAvLgMzER4J843n
+VvGwXSEPeazfAKwrxuhyAQKBgQCOm5TPYlyNVNhy20h18d2zCivOoPn3luhKXtd5
+7OP4kw2PIYpoesqjcnC2MeS1eLlgfli70y5hVqqXLHOYlUzcIWr51iMAkREbo6oG
+QqkVmoAWlsfOiICGRC5vPM4f0sPwt4NCyt05p0fWFKd1hn5u7Ryfba90OfWUYfny
+UX5IsQKBgQCswer4Qc3UepkiYxGwSTxgIh4kYlmamU2I00Kar4uFAr9JsCbk98f0
+kaCUNZjrrvTwgRmdhwcpMDiMW/F4QkNk0I2unHcoAvzNop6c22VhHJU2XJhrQ57h
+n1iPiw0NLXiA4RQwMUMjtt3nqlpLOTXGtsF8TmpWPcAN2QcTxOutzw==
+-----END RSA PRIVATE KEY-----
diff --git a/nixos/tests/nginx/proxyprotocol/ca.cert.pem b/nixos/tests/nginx/proxyprotocol/ca.cert.pem
new file mode 100644
index 000000000000..c0b2cc8f3df2
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/ca.cert.pem
@@ -0,0 +1,20 @@
+-----BEGIN CERTIFICATE-----
+MIIDSzCCAjOgAwIBAgIITnUr3xFw4oEwDQYJKoZIhvcNAQELBQAwIDEeMBwGA1UE
+AxMVbWluaWNhIHJvb3QgY2EgNGU3NTJiMCAXDTIzMDEzMDAzNDExOFoYDzIxMjMw
+MTMwMDM0MTE4WjAgMR4wHAYDVQQDExVtaW5pY2Egcm9vdCBjYSA0ZTc1MmIwggEi
+MA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC1SrJT9k3zXIXApEyL5UDlw7F6
+MMOqE5d+8ZwMccHbEKLu0ssNRY+j31tnNYQ/r5iCNeNgUZccKBgzdU0ysyw5n4tw
+0y+MTD9fCfUXYcc8pJRPRolo6zxYO9W7WJr0nfJZ+p7zFRAjRCmzXdnZjKz0EGcg
+x9mHwn//3SuLt1ItK1n3aZ6im9NlcVtunDe3lCSL0tRgy7wDGNvWDZMO49jk4AFU
+BlMqScuiNpUzYgCxNaaGMuH3M0f0YyRAxSs6FWewLtqTIaVql7HL+3PcGAhvlKEZ
+fvfaf80F9aWI88sbEddTA0s5837zEoDwGpZl3K5sPU/O3MVEHIhAY5ICG0IBAgMB
+AAGjgYYwgYMwDgYDVR0PAQH/BAQDAgKEMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggr
+BgEFBQcDAjASBgNVHRMBAf8ECDAGAQH/AgEAMB0GA1UdDgQWBBRsl8kmCN4C/PHe
+xh5xjFOsKYgX9jAfBgNVHSMEGDAWgBRsl8kmCN4C/PHexh5xjFOsKYgX9jANBgkq
+hkiG9w0BAQsFAAOCAQEAmvgpU+q+TBbz+9Y2rdiIeTfeDXtMNPf+nKI3zxYztRGC
+MoKP6jCQaFSQra4BVumFLV38DoqR1pOV1ojkiyO5c/9Iym/1Wmm8LeqgsHNqSgyS
+C7wvBcb/N9PzIBQFq/RiboDoC7bqK/0zQguCmBtGceH+AVpQyfXM+P78B1EkHozu
+67igP8GfouPp2s4Vd5P2XGkA6vMgYCtFEnCbtmmo7C8B+ymhD/D9axpMKQ1OaBg9
+jfqLOlk+Rc2nYZuaDjnUmlTkYjC6EwCNe9weYkSJgQ9QzoGJLIRARsdQdsp3C2fZ
+l2UZKkDJ2GPrrc+TdaGXZTYi0uMmvQsEKZXtqAzorQ==
+-----END CERTIFICATE-----
diff --git a/nixos/tests/nginx/proxyprotocol/ca.key.pem b/nixos/tests/nginx/proxyprotocol/ca.key.pem
new file mode 100644
index 000000000000..717948f5b879
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/ca.key.pem
@@ -0,0 +1,27 @@
+-----BEGIN RSA PRIVATE KEY-----
+MIIEpQIBAAKCAQEAtUqyU/ZN81yFwKRMi+VA5cOxejDDqhOXfvGcDHHB2xCi7tLL
+DUWPo99bZzWEP6+YgjXjYFGXHCgYM3VNMrMsOZ+LcNMvjEw/Xwn1F2HHPKSUT0aJ
+aOs8WDvVu1ia9J3yWfqe8xUQI0Qps13Z2Yys9BBnIMfZh8J//90ri7dSLStZ92me
+opvTZXFbbpw3t5Qki9LUYMu8Axjb1g2TDuPY5OABVAZTKknLojaVM2IAsTWmhjLh
+9zNH9GMkQMUrOhVnsC7akyGlapexy/tz3BgIb5ShGX732n/NBfWliPPLGxHXUwNL
+OfN+8xKA8BqWZdyubD1PztzFRByIQGOSAhtCAQIDAQABAoIBAQCLeAWs1kWtvTYg
+t8UzspC0slItAKrmgt//hvxYDoPmdewC8yPG+AbDOSfmRKOTIxGeyro79UjdHnNP
+0yQqpvCU/AqYJ7/inR37jXuCG3TdUHfQbSF1F9N6xb1tvYKoQYKaelYiB8g8eUnj
+dYYM+U5tDNlpvJW6/YTfYFUJzWRo3i8jj5lhbkjcJDvdOhVxMXNXJgJAymu1KysE
+N1da2l4fzmuoN82wFE9KMyYSn+LOLWBReQQmXHZPP+2LjRIVrWoFoV49k2Ylp9tH
+yeaFx1Ya/wVx3PRnSW+zebWDcc0bAua9XU3Fi42yRq5iXOyoXHyefDfJoId7+GAO
+IF2qRw9hAoGBAM1O1l4ceOEDsEBh7HWTvmfwVfkXgT6VHeI6LGEjb88FApXgT+wT
+1s1IWVVOigLl9OKQbrjqlg9xgzrPDHYRwu5/Oz3X2WaH6wlF+d+okoqls6sCEAeo
+GfzF3sKOHQyIYjttCXE5G38uhIgVFFFfK97AbUiY8egYBr0zjVXK7xINAoGBAOIN
+1pDBFBQIoKj64opm/G9lJBLUpWLBFdWXhXS6q2jNsdY1mLMRmu/RBaKSfGz7W1a/
+a2WBedjcnTWJ/84tBsn4Qj5tLl8xkcXiN/pslWzg724ZnVsbyxM9KvAdXAma3F0g
+2EsYq8mhvbAEkpE+aoM6jwOJBnMhTRZrNMKN2lbFAoGAHmZWB4lfvLG3H1FgmehO
+gUVs9X0tff7GdgD3IUsF+zlasKaOLv6hB7R2xdLjTJqQMBwCyQ6zOYYtUD/oMHNg
+0b+1HesgHbZybuUVorBrQmxWtjOP/BJABtWlrlkso/Zt1S7H/yPdlm9k4GF+qK3W
+6RzFEcLTzvH/zXQcsV9jFuECgYEAhaX+1KiC0XFkY2OpaoCHAOlAUa3NdjyIRzcF
+XUU8MINkgCxB8qUXAHCJL1wCGoDluL0FpwbM3m1YuR200tYGLIUNzVDJ2Ng6wk8E
+H5fxJGU8ydB1Gzescdx5NWt2Tet0G89ecc/NSTHKL3YUnbDUUm/dvA5YdNscc4PA
+tsIdc60CgYEArvU1MwqGQUTDKUmaM2t3qm70fbwmOViHfyTWpn4aAQR3sK16iJMm
+V+dka62L/VYs5CIbzXvCioyugUMZGJi/zIwrViRzqJQbNnPADAW4lG88UxXqHHAH
+q33ivjgd9omGFb37saKOmR44KmjUIDvSIZF4W3EPwAMEyl5mM31Ryns=
+-----END RSA PRIVATE KEY-----
diff --git a/nixos/tests/nginx/proxyprotocol/default.nix b/nixos/tests/nginx/proxyprotocol/default.nix
new file mode 100644
index 000000000000..2711082d3b3b
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/default.nix
@@ -0,0 +1,168 @@
+let
+  certs = import ./snakeoil-certs.nix;
+in
+{
+  lib,
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-proxyprotocol-${name}";
+
+  meta = {
+    maintainers = with lib.maintainers; [ raitobezarius ];
+  };
+
+  nodes = {
+    webserver =
+      { pkgs, lib, ... }:
+      {
+        environment.systemPackages = [ pkgs.netcat ];
+        security.pki.certificateFiles = [
+          certs.ca.cert
+        ];
+
+        networking.extraHosts = ''
+          127.0.0.5 proxy.test.nix
+          127.0.0.5 noproxy.test.nix
+          127.0.0.3 direct-nossl.test.nix
+          127.0.0.4 unsecure-nossl.test.nix
+          127.0.0.2 direct-noproxy.test.nix
+          127.0.0.1 direct-proxy.test.nix
+        '';
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+          defaultListen = [
+            {
+              addr = "127.0.0.1";
+              proxyProtocol = true;
+              ssl = true;
+            }
+            { addr = "127.0.0.2"; }
+            {
+              addr = "127.0.0.3";
+              ssl = false;
+            }
+            {
+              addr = "127.0.0.4";
+              ssl = false;
+              proxyProtocol = true;
+            }
+          ];
+          commonHttpConfig = ''
+            log_format pcombined '(proxy_protocol=$proxy_protocol_addr) - (remote_addr=$remote_addr) - (realip=$realip_remote_addr) - (upstream=) - (remote_user=$remote_user) [$time_local] '
+                          '"$request" $status $body_bytes_sent '
+                          '"$http_referer" "$http_user_agent"';
+            access_log /var/log/nginx/access.log pcombined;
+            error_log /var/log/nginx/error.log;
+          '';
+          virtualHosts =
+            let
+              commonConfig = {
+                locations."/".return = "200 '$remote_addr'";
+                extraConfig = ''
+                  set_real_ip_from 127.0.0.5/32;
+                  real_ip_header proxy_protocol;
+                '';
+              };
+            in
+            {
+              "*.test.nix" = commonConfig // {
+                sslCertificate = certs."*.test.nix".cert;
+                sslCertificateKey = certs."*.test.nix".key;
+                forceSSL = true;
+              };
+              "direct-nossl.test.nix" = commonConfig;
+              "unsecure-nossl.test.nix" = commonConfig // {
+                extraConfig = ''
+                  real_ip_header proxy_protocol;
+                '';
+              };
+            };
+        };
+
+        services.sniproxy = {
+          enable = true;
+          config = ''
+            error_log {
+              syslog daemon
+            }
+            access_log {
+              syslog daemon
+            }
+            listener 127.0.0.5:443 {
+              protocol tls
+              source 127.0.0.5
+            }
+            table {
+              ^proxy\.test\.nix$   127.0.0.1 proxy_protocol
+              ^noproxy\.test\.nix$ 127.0.0.2
+            }
+          '';
+        };
+      };
+  };
+
+  testScript = ''
+    def check_origin_ip(src_ip: str, dst_url: str, failure: bool = False, proxy_protocol: bool = False, expected_ip: str | None = None):
+      check = webserver.fail if failure else webserver.succeed
+      if expected_ip is None:
+        expected_ip = src_ip
+
+      return check(f"curl {'--haproxy-protocol' if proxy_protocol else '''} --interface {src_ip} --fail -L {dst_url} | grep '{expected_ip}'")
+
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_unit("sniproxy")
+    # This should be closed by virtue of ssl = true;
+    webserver.wait_for_closed_port(80, "127.0.0.1")
+    # This should be open by virtue of no explicit ssl
+    webserver.wait_for_open_port(80, "127.0.0.2")
+    # This should be open by virtue of ssl = true;
+    webserver.wait_for_open_port(443, "127.0.0.1")
+    # This should be open by virtue of no explicit ssl
+    webserver.wait_for_open_port(443, "127.0.0.2")
+    # This should be open by sniproxy
+    webserver.wait_for_open_port(443, "127.0.0.5")
+    # This should be closed by sniproxy
+    webserver.wait_for_closed_port(80, "127.0.0.5")
+
+    # Sanity checks for the NGINX module
+    # direct-HTTP connection to NGINX without TLS, this checks that ssl = false; works well.
+    check_origin_ip("127.0.0.10", "http://direct-nossl.test.nix/")
+    # webserver.execute("openssl s_client -showcerts -connect direct-noproxy.test.nix:443")
+    # direct-HTTP connection to NGINX with TLS
+    check_origin_ip("127.0.0.10", "http://direct-noproxy.test.nix/")
+    check_origin_ip("127.0.0.10", "https://direct-noproxy.test.nix/")
+    # Well, sniproxy is not listening on 80 and cannot redirect
+    check_origin_ip("127.0.0.10", "http://proxy.test.nix/", failure=True)
+    check_origin_ip("127.0.0.10", "http://noproxy.test.nix/", failure=True)
+
+    # Actual PROXY protocol related tests
+    # Connecting through sniproxy should passthrough the originating IP address.
+    check_origin_ip("127.0.0.10", "https://proxy.test.nix/")
+    # Connecting through sniproxy to a non-PROXY protocol enabled listener should not pass the originating IP address.
+    check_origin_ip("127.0.0.10", "https://noproxy.test.nix/", expected_ip="127.0.0.5")
+
+    # Attack tests against spoofing
+    # Let's try to spoof our IP address by connecting direct-y to the PROXY protocol listener.
+    # FIXME(RaitoBezarius): rewrite it using Python + (Scapy|something else) as this is too much broken unfortunately.
+    # Or wait for upstream curl patch.
+    # def generate_attacker_request(original_ip: str, target_ip: str, dst_url: str):
+    #     return f"""PROXY TCP4 {original_ip} {target_ip} 80 80
+    #     GET / HTTP/1.1
+    #     Host: {dst_url}
+
+    #     """
+    # def spoof(original_ip: str, target_ip: str, dst_url: str, tls: bool = False, expect_failure: bool = True):
+    #   method = webserver.fail if expect_failure else webserver.succeed
+    #   port = 443 if tls else 80
+    #   print(webserver.execute(f"cat <<EOF | nc {target_ip} {port}\n{generate_attacker_request(original_ip, target_ip, dst_url)}\nEOF"))
+    #   return method(f"cat <<EOF | nc {target_ip} {port} | grep {original_ip}\n{generate_attacker_request(original_ip, target_ip, dst_url)}\nEOF")
+
+    # check_origin_ip("127.0.0.10", "http://unsecure-nossl.test.nix", proxy_protocol=True)
+    # spoof("1.1.1.1", "127.0.0.4", "direct-nossl.test.nix")
+    # spoof("1.1.1.1", "127.0.0.4", "unsecure-nossl.test.nix", expect_failure=False)
+  '';
+}
diff --git a/nixos/tests/nginx/proxyprotocol/generate-certs.nix b/nixos/tests/nginx/proxyprotocol/generate-certs.nix
new file mode 100644
index 000000000000..c8e6a5dc3121
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/generate-certs.nix
@@ -0,0 +1,34 @@
+# Minica can provide a CA key and cert, plus a key
+# and cert for our fake CA server's Web Front End (WFE).
+{
+  pkgs ? import <nixpkgs> { },
+  minica ? pkgs.minica,
+  runCommandCC ? pkgs.runCommandCC,
+}:
+let
+  conf = import ./snakeoil-certs.nix;
+  domain = conf.domain;
+  domainSanitized = pkgs.lib.replaceStrings [ "*" ] [ "_" ] domain;
+in
+runCommandCC "generate-tests-certs"
+  {
+    buildInputs = [
+      (minica.overrideAttrs (old: {
+        postPatch = ''
+          sed -i 's_NotAfter: time.Now().AddDate(2, 0, 30),_NotAfter: time.Now().AddDate(20, 0, 0),_' main.go
+        '';
+      }))
+    ];
+
+  }
+  ''
+    minica \
+      --ca-key ca.key.pem \
+      --ca-cert ca.cert.pem \
+      --domains "${domain}"
+
+    mkdir -p $out
+    mv ca.*.pem $out/
+    mv ${domainSanitized}/key.pem $out/${domainSanitized}.key.pem
+    mv ${domainSanitized}/cert.pem $out/${domainSanitized}.cert.pem
+  ''
diff --git a/nixos/tests/nginx/proxyprotocol/snakeoil-certs.nix b/nixos/tests/nginx/proxyprotocol/snakeoil-certs.nix
new file mode 100644
index 000000000000..3468c2c041a8
--- /dev/null
+++ b/nixos/tests/nginx/proxyprotocol/snakeoil-certs.nix
@@ -0,0 +1,15 @@
+let
+  domain = "*.test.nix";
+  domainSanitized = "_.test.nix";
+in
+{
+  inherit domain;
+  ca = {
+    cert = ./ca.cert.pem;
+    key = ./ca.key.pem;
+  };
+  "${domain}" = {
+    cert = ./. + "/${domainSanitized}.cert.pem";
+    key = ./. + "/${domainSanitized}.key.pem";
+  };
+}
diff --git a/nixos/tests/nginx/pubhtml.nix b/nixos/tests/nginx/pubhtml.nix
new file mode 100644
index 000000000000..0863db9722c0
--- /dev/null
+++ b/nixos/tests/nginx/pubhtml.nix
@@ -0,0 +1,29 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-pubhtml-${name}";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      systemd.services.nginx.serviceConfig.ProtectHome = "read-only";
+      services.nginx.enable = true;
+      services.nginx.package = mkPackage pkgs;
+      services.nginx.virtualHosts.localhost = {
+        locations."~ ^/\\~([a-z0-9_]+)(/.*)?$".alias = "/home/$1/public_html$2";
+      };
+      users.users.foo.isNormalUser = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("nginx")
+    machine.wait_for_open_port(80)
+    machine.succeed("chmod 0711 /home/foo")
+    machine.succeed("su -c 'mkdir -p /home/foo/public_html' foo")
+    machine.succeed("su -c 'echo bar > /home/foo/public_html/bar.txt' foo")
+    machine.succeed('test "$(curl -fvvv http://localhost/~foo/bar.txt)" = bar')
+  '';
+}
diff --git a/nixos/tests/nginx/sso.nix b/nixos/tests/nginx/sso.nix
new file mode 100644
index 000000000000..8653b46c5cbb
--- /dev/null
+++ b/nixos/tests/nginx/sso.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-sso-${name}";
+  meta = {
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.nginx.package = mkPackage pkgs;
+    services.nginx.sso = {
+      enable = true;
+      configuration = {
+        listen = {
+          addr = "127.0.0.1";
+          port = 8080;
+        };
+
+        providers.token.tokens = {
+          myuser = {
+            _secret = pkgs.writeText "secret-token" "MyToken";
+          };
+        };
+
+        acl = {
+          rule_sets = [
+            {
+              rules = [
+                {
+                  field = "x-application";
+                  equals = "MyApp";
+                }
+              ];
+              allow = [ "myuser" ];
+            }
+          ];
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("nginx-sso.service")
+    machine.wait_for_open_port(8080)
+
+    with subtest("No valid user -> 401"):
+        machine.fail("curl -sSf http://localhost:8080/auth")
+
+    with subtest("Valid user but no matching ACL -> 403"):
+        machine.fail(
+            "curl -sSf -H 'Authorization: Token MyToken' http://localhost:8080/auth"
+        )
+
+    with subtest("Valid user and matching ACL -> 200"):
+        machine.succeed(
+            "curl -sSf -H 'Authorization: Token MyToken' -H 'X-Application: MyApp' http://localhost:8080/auth"
+        )
+  '';
+}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index d2ec066d9651..e426877814f3 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -326,19 +326,20 @@ mkDerivation {
           globalredirect
           grpc-error-pages
           lua
+          mime
           modsecurity
           moreheaders
           njs
           otel
+          proxyprotocol
+          pubhtml
+          sso
           status-page
           tmpdir
           unix-socket
           ;
         inherit (nixosTests)
           nginx-http3
-          nginx-proxyprotocol
-          nginx-pubhtml
-          nginx-sso
           ;
         variants = lib.recurseIntoAttrs nixosTests.nginx-variants;
         acme-integration = nixosTests.acme.nginx;
