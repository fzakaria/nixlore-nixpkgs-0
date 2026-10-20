From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: vendored CA PEM bundles
Date: Tue, 20 Oct 2026 20:46:46 +0000
Message-ID: <576541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576541
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576475. Related to: #576485.
Packages in NixOS 26.05 that ship their own CA trust store as: **vendored pem bundle**. They do not get `cacert` updates, such as the removal of distrusted roots. The list comes from the scanner at https://github.com/zimbatm/nix-cacert-scan (run it on your own closure with `nix run github:zimbatm/nix-cacert-scan -- /run/current-system`).
**Fix:** Replace the file with a symlink to `${cacert}/etc/ssl/certs/ca-bundle.crt`, or point the program at it.
When you fix a package, tick its entry and add the PR number. "ECC G3" in the scan means the store trusts `emSign ECC Root CA - G3`; "stale bundle" means the store is older than the emSign roots.[+] "trusts AAA" means the store trusts Sectigo `AAA Certificate Services` as a root; AAA cross-signed the eight compromised intermediates (valid until 2028), so such a store is affected even when it is stale and has no ECC G3.[/+]
- [x] **akkoma** — `/lib/castore-1.0.17/priv/cacerts.pem` (+1 more) — #576652 (beamPackages)
- [ ] **anki** — `/lib/python3.13/site-packages/pip/_vendor/certifi/cacert.pem`
- [ ] **ansible-language-server** — `/lib/node_modules/ansible-language-server/node_modules/@vscode/vsce-sign-darwin-x64/bin/vsce-sign` (+3 more) · trusts AAA
- [ ] **arduino-core** — `/share/arduino/tools/WiFi101/tool/firmwares/NINA/1.1.0/NINA_W102.bin` (+32 more) · stale bundle, no ECC G3 · trusts AAA
- [x] **autenticacao-gov-pt-bin** — `/app/share/certs/cacerts.pem` · stale bundle, no ECC G3 · trusts AAA — #577806
- [x] **autopsy** — `/autopsy/plaso/plaso-20180818-amd64/certifi/cacert.pem` (+2 more) · stale bundle, no ECC G3 · trusts AAA — #578569
- [x] **awscli2** — `/lib/python3.13/site-packages/awscli/botocore/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #576582
- [ ] **azure-functions-core-tools** — `/lib/azure-functions-core-tools/workers/powershell/7/Grpc.Core.dll` (+6 more) · trusts AAA
- [x] **bazarr** — `/share/bazarr/libs/certifi/cacert.pem` — #577583
- [x] **blink-qt** — `/share/blink/tls/ca.crt` · trusts AAA — #577808
- [ ] **box** — `/share/php/box/fixtures/build/dir019/composer.phar` (+2 more) · trusts AAA
- [ ] **castopod** — `/share/castopod/vendor/composer/ca-bundle/res/cacert.pem` · trusts AAA
- [ ] **castor** — `/share/php/castor/vendor/composer/ca-bundle/res/cacert.pem`
- [ ] **cheating-daddy** — `/share/cheating-daddy/resources/app.asar` · trusts AAA
- [x] **civicrm** — `/civicrm/vendor/totten/ca-config/src/CA/Config/cacert.pem` · trusts AAA — #578577
- [x] **composer** — `/share/php/composer/vendor/composer/ca-bundle/res/cacert.pem` — #576561
- [x] **cudatext** — `/share/cudatext/py/sys/certifi/cacert.pem` · trusts AAA — #578545
- [ ] **cypress** — `/opt/cypress/browser_v8_context_snapshot.bin` · stale bundle, no ECC G3 · trusts AAA
- [ ] **dolibarr** — `/htdocs/includes/geoip2/geoip2.phar` (+1 more) · trusts AAA
- [ ] **dotnet-repl** — `/lib/dotnet-repl/.store/dotnet-repl/0.3.250/dotnet-repl/0.3.250/dotnet-repl.nupkg` (+3 more) · trusts AAA
- [ ] **dotnet-vmr** — `/lib/dotnet-sdk-8.0.131-linux-x64/sdk/8.0.131/trustedroots/codesignctl.pem` (+19 more) · trusts AAA
- [x] **eddie** — `/share/eddie-ui/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #577169
- [ ] **equibop** — `/opt/Equibop/resources/app.asar`
- [x] **flyspray** — `/share/php/flyspray/vendor/guzzle/guzzle/src/Guzzle/Http/Resources/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #578581
- [x] **freefilesync** — `/Resources/cacert.pem` — #577801
- [x] **gam** — `/lib/python3.13/site-packages/gam/cacerts.pem` · stale bundle, no ECC G3 — #577133
- [x] **gnustep-base** — `/lib/GNUstep/Libraries/gnustep-base/Versions/1.29/Resources/GSTLS/ca-certificates.crt` · stale bundle, no ECC G3 · trusts AAA — #578593
- [x] **google-app-engine-go-sdk** — `/share/go_appengine/lib/cacerts/cacerts.txt` (+5 more) · stale bundle, no ECC G3 · trusts AAA — #577226 (package removed)
- [x] **gpac** — `/share/gpac/res/ca-bundle.crt` · trusts AAA — #577803
- [ ] **grav** — `/bin/composer.phar` (+1 more) · trusts AAA
- [x] **grpc** — `/share/grpc/roots.pem` · trusts AAA — no change needed: the C core reads `/etc/ssl/certs/ca-certificates.crt` and never this file
- [ ] **gsoap** — `/share/gsoap/plugin/cacerts.c` · trusts AAA
- [x] **h2o** — `/share/h2o/ca-bundle.crt` · trusts AAA — #577128
- [x] **headphones** — `/opt/headphones/lib/certifi/cacert.pem` · trusts AAA — #577580
- [ ] **httptoolkit** — `/share/httptoolkit/resources/app.asar` · trusts AAA
- [x] **invoiceplane** — `/application/config/cacert.pem` (+1 more) · trusts AAA — #577129
- [ ] **it-tools** — `/lib/assets/pdf-signature-checker-420532d1.js` · trusts AAA
- [x] **itgmania** — `/itgmania/Data/ca-bundle.crt` · trusts AAA — #577807
- [ ] **ivette** — `/share/lib/ivette/resources/app.asar` · trusts AAA
- [x] **julia** — `/share/julia/cert.pem` · trusts AAA — #578574
- [x] **julia-bin** — `/share/julia/cert.pem` · trusts AAA — #577130
- [x] **kodi** — `/share/kodi/system/certs/cacert.pem` — #578592
- [x] **liblinphone** — `/share/linphone/rootca.pem` · trusts AAA — #577802
- [x] **libressl** — `/etc/ssl/cert.pem` — #576513
- [ ] **logstash-oss** — `/logstash-core/lib/logstash/certs/cacert.pem` (+3 more) · stale bundle, no ECC G3 · trusts AAA
- [x] **matomo** — `/share/vendor/composer/ca-bundle/res/cacert.pem` — #577585
- [X] **mobilizon** — `/lib/certifi-2.15.0/priv/cacerts.pem` (+1 more) — #576652 (beamPackages)
- [ ] **modsecurity** — `/iis/curl-ca-bundle.crt` · stale bundle, no ECC G3 · trusts AAA
- [x] **monica** — `/vendor/composer/ca-bundle/res/cacert.pem` (+1 more) · trusts AAA — #577584
- [x] **moodle** — `/share/moodle/public/lib/cacert.pem` (+1 more) · stale bundle, no ECC G3 · trusts AAA — #577805
- [ ] **movim** — `/share/php/movim/vendor/composer/ca-bundle/res/cacert.pem`
- [x] **mstflint** — `/etc/mstflint/ca-bundle.crt` · trusts AAA — #577799
- [x] **n98-magerun2** — `/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem` — #578559
- [x] **netsurf** — `/share/ca-bundle.txt` · trusts AAA — #576979
- [x] **nextcloud** — `/resources/config/ca-bundle.crt` — #576600
- [x] **nmap** — `/share/ncat/ca-bundle.crt` · stale bundle, no ECC G3 · trusts AAA — #576568
- [x] **osquery** — `/share/osquery/certs/certs.pem` · trusts AAA — #576516
- [ ] **part-db** — `/vendor/composer/ca-bundle/res/cacert.pem`
- [x] **pgsql-tools** — `/lib/pgsql-tools/_internal/certifi/cacert.pem` — #578585
- [x] **pinchflat** — `/lib/certifi-2.15.0/priv/cacerts.pem` (+1 more) — #576652 (beamPackages)
- [x] **pipenv** — `/lib/python3.13/site-packages/pipenv/patched/pip/_vendor/certifi/cacert.pem` — #578553
- [x] **plausible** — `/lib/certifi-2.15.0/priv/cacerts.pem` (+1 more) — #576652 (beamPackages)
- [X] **pleroma** — `/lib/castore-1.0.15/priv/cacerts.pem` (+1 more) · trusts AAA — https://github.com/NixOS/nixpkgs/pull/576652 (beamPackages)
- [ ] **polar-bookshelf1** — `/share/polar-bookshelf/resources/app.asar` · trusts AAA
- [x] **poptracker** — `/share/poptracker/cacert.pem` — #577800
- [x] **pur** — `/lib/python3.13/site-packages/pur/packages/pip/_vendor/certifi/cacert.pem` · trusts AAA — #578141
- [x] **python3Packages.aliyun-python-sdk-core** — `/lib/python3.14/site-packages/aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem` (+1 more) · stale bundle, no ECC G3 · trusts AAA — #577578
- [x] **python3Packages.botocore** — `/lib/python3.14/site-packages/botocore/cacert.pem` (+1 more) · stale bundle, no ECC G3 · trusts AAA — #576583
- [ ] **python3Packages.cryptodatahub** — `/lib/python3.14/site-packages/cryptodatahub/common/root-certificate.json` (+1 more) · trusts AAA
- [x] **python3Packages.grpcio** — `/lib/python3.14/site-packages/grpc/_cython/_credentials/roots.pem` (+1 more) · trusts AAA — #576514
- [x] **python3Packages.httplib2** — `/lib/python3.13/site-packages/httplib2/cacerts.txt` (+1 more) · stale bundle, no ECC G3 · trusts AAA — #577080
- [ ] **python3Packages.mscerts** — `/lib/python3.14/site-packages/mscerts/cacert.pem` (+1 more) · trusts AAA
- [x] **python3Packages.pex** — `/lib/python3.14/site-packages/pex/vendor/_vendored/pip/pip/_vendor/certifi/cacert.pem` (+1 more) · trusts AAA — #578576
- [x] **python3Packages.pip** — `/lib/python3.14/site-packages/pip/_vendor/certifi/cacert.pem` (+1 more) — #576525
- [x] **python3Packages.raven** — `/lib/python3.14/site-packages/raven/data/cacert.pem` (+1 more) · stale bundle, no ECC G3 · trusts AAA — #577134
- [x] **python3Packages.stripe** — `/lib/python3.14/site-packages/stripe/data/ca-certificates.crt` (+1 more) — #577579
- [x] **python3Packages.wassima** — `/lib/python3.13/site-packages/wassima/_os/_embed.py` (+5 more) — #578891
- [x] **rainloop-community** — `/rainloop/v/1.16.0/app/libraries/tmhOAuth/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #578586
- [x] **renpy** — `/share/renpy/lib/python3.12/certifi/cacert.pem` — #578587
- [ ] **roave-backward-compatibility-check** — `/share/php/roave-backward-compatibility-check/vendor/composer/ca-bundle/res/cacert.pem`
- [x] **rubyPackages.algoliasearch** — `/lib/ruby/gems/4.0.0/gems/algoliasearch-1.27.5/resources/ca-bundle.crt` (+2 more) · stale bundle, no ECC G3 · trusts AAA — #577131
- [x] **rubyPackages.certified** — `/lib/ruby/gems/4.0.0/gems/certified-1.0.0/certs/ca-bundle.crt` (+2 more) · stale bundle, no ECC G3 · trusts AAA — #577602
- [x] **rubyPackages.excon** — `/lib/ruby/gems/4.0.0/gems/excon-1.3.1/data/cacert.pem` (+2 more) — #577131
- [x] **rubyPackages.httpclient** — `/lib/ruby/gems/3.4.0/gems/httpclient-2.9.0/lib/httpclient/cacert.pem` (+5 more) · stale bundle, no ECC G3 · trusts AAA — #577131
- [x] **rubyPackages.nap** — `/lib/ruby/gems/4.0.0/gems/nap-1.1.0/support/cacert.pem` (+2 more) · stale bundle, no ECC G3 · trusts AAA — #577131
- [ ] **sickgear** — `/opt/sickgear/lib/certifi/cacert.pem`
- [x] **supertuxkart** — `/share/supertuxkart/data/cacert.pem` · trusts AAA — #577798
- [x] **tautulli** — `/libexec/tautulli/lib/certifi/cacert.pem` — #577581
- [ ] **testssl.sh** — `/etc/Java.pem` (+4 more) · trusts AAA
- [ ] **vscode-extension-tsyesika-guile-scheme-enhanced** — `/share/vscode/extensions/tsyesika.guile-scheme-enhanced/node_modules/node/bin/node` (+2 more) · trusts AAA
- [x] **wordpress** — `/share/wordpress/wp-includes/certificates/ca-bundle.crt` — #576572
- [x] **wordpress-plugin-hcaptcha-for-forms-and-more** — `/vendor/composer/ca-bundle/res/cacert.pem` — #576579
- [x] **wordpress-plugin-wpforms-lite** — `/vendor_prefixed/stripe/stripe-php/data/ca-certificates.crt` · trusts AAA — #576579
- [x] **wp-cli** — `/share/wp-cli/wp-cli.phar` · trusts AAA — #576589
- [x] **zoneminder** — `/share/zoneminder/www/api/lib/Cake/Config/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #577804

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576541
