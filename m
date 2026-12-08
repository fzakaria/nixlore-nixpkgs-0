From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/strongswan-swanctl: update options for strongswan 6.2.0
Date: Tue, 08 Dec 2026 01:12:28 +0000
Message-ID: <599040.patch.f3f06b2d7cdf@nixpkgs.nixlore.dev>
In-Reply-To: <599040@nixpkgs.nixlore.dev>
References: <599040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599040/commits/f3f06b2d7cdfafdfaaa15900af66e15baaeca73e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e8cbe96025ad043dec667d1ff630746e4f322fa)
---
 .../strongswan-swanctl/swanctl-params.nix     | 189 ++++++++++--------
 1 file changed, 102 insertions(+), 87 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
index 07b7fa0176b8..472b0c9f8d01 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
@@ -14,8 +14,9 @@ with (import ./param-constructors.nix lib);
 let
   certParams = {
     file = mkOptionalStrParam ''
-      Absolute path to the certificate to load. Passed as-is to the daemon, so
-      it must be readable by it.
+      Absolute path to the certificate to load. Passed as-is to the daemon, so it
+      must be readable by it. Be aware that only the first certificate
+      from a PEM-encoded certificate bundle is loaded.
 
       Configure either this or {option}`handle`, but not both, in one section.
     '';
@@ -424,19 +425,20 @@ in
               '';
 
               certs = mkCommaSepListParam [ ] ''
-                List of certificate candidates to use for
-                authentication. The certificates may use a relative path from the
-                swanctl `x509` directory or an absolute path.
-
-                The certificate used for authentication is selected based on the
-                received certificate request payloads. If no appropriate CA can be
-                located, the first certificate is used.
+                List of certificate candidates to use for authentication.
+                The certificates may use a relative path from the swanctl `x509`
+                directory or an absolute path. Be aware that only the first end entity
+                certificate from a PEM-encoded certificate bundle is loaded.
+
+                The certificate used for authentication is selected based on the received
+                certificate request payloads. If no appropriate CA can be located, the
+                first certificate is used.
               '';
 
               cert = mkPrefixedAttrsOfParams certParams ''
-                Section for a certificate candidate to use for
-                authentication. Certificates in certs are transmitted as binary blobs,
-                these sections offer more flexibility.
+                Section for a certificate candidate to use for authentication. Certificates
+                in {option}`certs` are transmitted as binary blobs, these sections offer more
+                flexibility.
               '';
 
               pubkeys = mkCommaSepListParam [ ] ''
@@ -449,45 +451,42 @@ in
               '';
 
               auth = mkStrParam "pubkey" ''
-                Authentication to perform locally.
-
-                - The default `pubkey` uses public key authentication
-                  using a private key associated to a usable certificate.
-                - `psk` uses pre-shared key authentication.
-                - The IKEv1 specific `xauth` is used for XAuth or Hybrid
-                  authentication,
-                - while the IKEv2 specific `eap` keyword defines EAP
-                  authentication.
-                - For `xauth`, a specific backend name may be appended,
-                  separated by a dash. The appropriate `xauth` backend is
-                  selected to perform the XAuth exchange. For traditional XAuth, the
-                  `xauth` method is usually defined in the second
-                  authentication round following an initial `pubkey` (or
-                  `psk`) round. Using `xauth` in the
-                  first round performs Hybrid Mode client authentication.
-                - For `eap`, a specific EAP method name may be appended, separated by a
-                  dash. An EAP module implementing the appropriate method is selected to
-                  perform the EAP conversation.
-                - Since 5.4.0, if both peers support RFC 7427 ("Signature Authentication
-                  in IKEv2") specific hash algorithms to be used during IKEv2
-                  authentication may be configured. To do so use `ike:`
-                  followed by a trust chain signature scheme constraint (see description
-                  of the {option}`remote` section's {option}`auth`
-                  keyword). For example, with `ike:pubkey-sha384-sha256`
-                  a public key signature scheme with either SHA-384 or SHA-256 would get
-                  used for authentication, in that order and depending on the hash
-                  algorithms supported by the peer. If no specific hash algorithms are
-                  configured, the default is to prefer an algorithm that matches or
-                  exceeds the strength of the signature key. If no constraints with
-                  `ike:` prefix are configured any signature scheme
-                  constraint (without `ike:` prefix) will also apply to
-                  IKEv2 authentication, unless this is disabled in
-                  {file}`strongswan.conf`. To use RSASSA-PSS signatures use
-                  `rsa/pss` instead of `pubkey` or
-                  `rsa` as in e.g.
-                  `ike:rsa/pss-sha256`. If `pubkey` or
-                  `rsa` constraints are configured RSASSA-PSS signatures
-                  will only be used if enabled in `strongswan.conf`(5).
+                Authentication to perform locally. `pubkey` uses public key authentication
+                using a private key associated to a usable certificate. `psk` uses
+                pre-shared key authentication. The IKEv1 specific `xauth` is used for
+                XAuth or Hybrid authentication, while the IKEv2 specific `eap` keyword
+                defines EAP authentication.
+
+                For `xauth`, a specific backend name may be appended, separated by a dash.
+                The appropriate _xauth_ backend is selected to perform the XAuth exchange.
+                For traditional XAuth, the `xauth` method is usually defined in the second
+                authentication round following an initial `pubkey` (or `psk`) round. Using
+                `xauth` in the first round performs Hybrid Mode client authentication.
+
+                For `eap`, a specific EAP method name may be appended, separated by a dash.
+                An EAP module implementing the appropriate method is selected to perform
+                the EAP conversation.
+
+                If both peers support RFC 7427 ("Signature Authentication in IKEv2")
+                specific hash algorithms to be used during IKEv2 authentication may be
+                configured. To do so use `ike:` followed by a trust chain signature scheme
+                constraint (see description of the remote section's auth keyword).
+                For example, with `ike:pubkey-sha384-sha256` a public key signature scheme
+                with either SHA-384 or SHA-256 would get used for authentication, in that
+                order and depending on the hash algorithms supported by the peer. If no
+                specific schemes are configured this way, the default is to prefer an
+                algorithm that matches or exceeds the strength of the signature key.
+                If no signature constraints with `ike:` prefix are configured, any signature
+                scheme constraint (without `ike:` prefix) will also apply to IKEv2
+                authentication, unless this is disabled in strongswan.conf. This
+                applies similarly for ECDSA curve constraints. If IKE-specific curve
+                constraints are found and no certificate is explicitly configured, the
+                curves will be used to select a suitable ECDSA private key.
+
+                To use RSASSA-PSS signatures use `rsa/pss` instead of `pubkey` or `rsa` as
+                in e.g. `ike:rsa/pss-sha256`. If `pubkey` or `rsa` constraints are
+                configured RSASSA-PSS signatures will only be used if enabled in
+                strongswan.conf.
               '';
 
               id = mkOptionalStrParam ''
@@ -563,15 +562,16 @@ in
               '';
 
               certs = mkCommaSepListParam [ ] ''
-                List of certificates to accept for authentication. The certificates may
-                use a relative path from the swanctl `x509` directory
-                or an absolute path.
+                Comma separated list of certificates to accept for authentication.
+                The certificates may use a relative path from the swanctl `x509`
+                directory or an absolute path. Be aware that only the first end entity
+                certificate from a PEM-encoded certificate bundle is loaded.
               '';
 
               cert = mkPrefixedAttrsOfParams certParams ''
-                Section for a certificate candidate to use for
-                authentication. Certificates in certs are transmitted as binary blobs,
-                these sections offer more flexibility.
+                Section for a certificate to accept for authentication. Certificates
+                in {option}`certs` are transmitted as binary blobs, these sections offer more
+                flexibility.
               '';
 
               ca_id = mkOptionalStrParam ''
@@ -585,14 +585,15 @@ in
               '';
 
               cacerts = mkCommaSepListParam [ ] ''
-                List of CA certificates to accept for
-                authentication. The certificates may use a relative path from the
-                swanctl `x509ca` directory or an absolute path.
+                Comma separated list of CA certificates to accept for authentication.
+                The certificates may use a relative path from the swanctl `x509ca`
+                directory or an absolute path. Be aware that only the first CA certificate
+                from a PEM-encoded certificate bundle is loaded.
               '';
 
               cacert = mkPrefixedAttrsOfParams certParams ''
                 Section for a CA certificate to accept for authentication. Certificates
-                in cacerts are transmitted as binary blobs, these sections offer more
+                in _cacerts_ are transmitted as binary blobs, these sections offer more
                 flexibility.
               '';
 
@@ -615,34 +616,48 @@ in
               '';
 
               auth = mkStrParam "pubkey" ''
-                Authentication to expect from remote. See the {option}`local`
-                section's {option}`auth` keyword description about the details of
-                supported mechanisms.
-
-                Since 5.4.0, to require a trustchain public key strength for the remote
-                side, specify the key type followed by the minimum strength in bits (for
-                example `ecdsa-384` or
-                `rsa-2048-ecdsa-256`). To limit the acceptable set of
-                hashing algorithms for trustchain validation, append hash algorithms to
-                pubkey or a key strength definition (for example
-                `pubkey-sha256-sha512`,
-                `rsa-2048-sha256-sha384-sha512` or
-                `rsa-2048-sha256-ecdsa-256-sha256-sha384`).
-                Unless disabled in {file}`strongswan.conf`, or explicit IKEv2
-                signature constraints are configured (refer to the description of the
-                {option}`local` section's {option}`auth` keyword for
-                details), such key types and hash algorithms are also applied as
-                constraints against IKEv2 signature authentication schemes used by the
-                remote side. To require RSASSA-PSS signatures use
-                `rsa/pss` instead of `pubkey` or
-                `rsa` as in e.g. `rsa/pss-sha256`. If
-                `pubkey` or `rsa` constraints are
-                configured RSASSA-PSS signatures will only be accepted if enabled in
-                `strongswan.conf`(5).
+                Authentication to expect from remote. See the local section's auth
+                keyword description about the details of supported mechanisms.
+
+                To require specific signature schemes in the trustchain for the remote side,
+                specify the key type followed by one or more accepted hash algorithms (e.g.
+                `pubkey-sha256-sha512` or `ecdsa-sha384`). For EdDSA, ML-DSA and composite
+                keys use `identity` as hash algorithm (e.g. `ed25519-identity`,
+                `mldsa87-identity`, `mldsa65+ed25519-identity` or
+                `MLDSA87_ED448-identity`). See `pki --gen` for a list of supported
+                composite key types. To require a specific public key strength for RSA or
+                ECDSA, specify the key type followed by the minimum strength in bits (e.g.
+                `ecdsa-384` or `rsa-3072-ecdsa-384`). Note that this does not enforce the
+                key type/signature scheme if no hash is specified after the strength. To
+                restrict the elliptic curves accepted for ECDSA public keys in the
+                trustchain, append one or more curve names or OIDs to an `ecdsa` key
+                type (for example `ecdsa-p256-sha256`, `ecdsa-1.3.36.3.3.2.8.1.1.11-sha384`
+                or `ecdsa-p384-brainpoolP384r1-sha384`). Again, without hash algorithm, this
+                does not enforce the signature scheme (i.e. curves will only be enforced if
+                ECDSA was used in the trustchain). Multiple curves may be specified as
+                alternatives. Names are matched case-insensitive and support the aliases
+                documented for `pki --gen`. However, hyphenated aliases like `p-256`
+                cannot be used here because dashes separate constraints.
+
+                Unless disabled in strongswan.conf, or explicit IKEv2 signature
+                constraints are configured (refer to the description of the local
+                section's auth keyword for details), such signature schemes are also
+                applied as constraints against IKEv2 signature authentication schemes used
+                by the remote side. This similarly applies to ECDSA curve constraints,
+                which may be specified with the `ike:` prefix to restrict the curves
+                allowed for IKEv2 ECDSA authentication. And as with signature schemes, if
+                no such IKE-specific curve constraints are configured and not disabled
+                globally, regular curve constraints are applied to the IKEv2 authentication
+                as well.
+
+                To require RSASSA-PSS signatures use `rsa/pss` instead of `pubkey` or `rsa`
+                as in e.g. `rsa/pss-sha256`. If `pubkey` or `rsa` constraints are configured
+                RSASSA-PSS signatures will only be accepted if enabled in
+                strongswan.conf.
 
                 To specify trust chain constraints for EAP-(T)TLS, append a colon to the
-                EAP method, followed by the key type/size and hash algorithm as
-                discussed above (e.g. `eap-tls:ecdsa-384-sha384`).
+                EAP method, followed by the key type/size and hash algorithm as discussed
+                above (e.g. `eap-tls:ecdsa-384-sha384`).
               '';
 
             }
