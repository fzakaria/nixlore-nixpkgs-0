From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: CA bundles inside wheels, jars and zips
Date: Tue, 20 Oct 2026 20:46:47 +0000
Message-ID: <576542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576542
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576475. Related to: #576485.

Packages in NixOS 26.05 that ship their own CA trust store as: **bundle inside a wheel, jar or zip**. They do not get `cacert` updates, such as the removal of distrusted roots. The list comes from the scanner at https://github.com/zimbatm/nix-cacert-scan (run it on your own closure with `nix run github:zimbatm/nix-cacert-scan -- /run/current-system`).

**Fix:** Patch the bundle inside the archive at build time, or patch the code to use the system store.

When you fix a package, tick its entry and add the PR number. "ECC G3" in the scan means the store trusts `emSign ECC Root CA - G3`; "stale bundle" means the store is older than the emSign roots. "trusts AAA" means the store trusts Sectigo `AAA Certificate Services` as a root; AAA cross-signed the eight compromised intermediates (valid until 2028), so such a store is affected even when it is stale and has no ECC G3.

- [ ] **apache-druid** — `/lib/google-api-client-2.2.0.jar!com/google/api/client/googleapis/google.jks` (+1 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **archipelago** — `/lib/opt/Archipelago/lib/library.zip!certifi/cacert.pem`
- [ ] **autopsy** — `/autopsy/modules/ext/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks` (+1 more) · trusts AAA
- [ ] **awscli2** — `/awscli-2.34.24-py3-none-any.whl!awscli/botocore/cacert.pem` · stale bundle, no ECC G3 · trusts AAA
- [ ] **biglybt** — `/share/biglybt/plugins/aercm/aercm_1.4.1.jar!com/aelitis/plugins/rcmplugin/resources/cacerts.def` · stale bundle, no ECC G3 · trusts AAA
- [x] **blink-qt** — `/blink-6.0.6-cp313-cp313-linux_x86_64.whl!blink-6.0.6.data/data/share/blink/tls/ca.crt` (+1 more) · trusts AAA — #577808
- [ ] **confluent-platform** — `/share/java/acl/acl-7.7.0.jar!com/google/api/client/googleapis/google.jks` (+3 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **cratedb** — `/lib/google-api-client-1.30.10.jar!com/google/api/client/googleapis/google.jks` (+1 more) · trusts AAA
- [ ] **dependency-track** — `/share/dependency-track/dependency-track.jar!WEB-INF/lib/google-api-client-2.9.0.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **dotnet-repl** — `/lib/dotnet-repl/.store/dotnet-repl/0.3.250/dotnet-repl/0.3.250/dotnet-repl.nupkg!tools/net9.0/any/.playwright/node/mac/node` (+7 more) · trusts AAA
- [ ] **eclipse-committers** — `/eclipse/plugins/org.eclipse.wildwebdeveloper.embedder.node.linux.x86_64_1.1.7.202510292239.jar!resources/node-v22.21.1-linux-x64.tar.gz!gunzip` (+3 more)
- [ ] **eclipse-jee** — `/eclipse/plugins/org.eclipse.wildwebdeveloper.embedder.node.linux.x86_64_1.1.7.202510292239.jar!resources/node-v22.21.1-linux-x64.tar.gz!gunzip` (+3 more)
- [ ] **fiji** — `/fiji/jars/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks` (+1 more) · trusts AAA
- [ ] **flink** — `/opt/flink/opt/flink-gs-fs-hadoop-2.2.0.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **flyway** — `/share/flyway/drivers/snowflake-jdbc-3.27.0.jar!net/snowflake/client/jdbc/internal/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **freerouting** — `/share/freerouting/freerouting-executable.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [x] **gam** — `/gam7-7.21.1-py3-none-any.whl!gam/cacerts.pem` · stale bundle, no ECC G3 — #577133
- [ ] **gatk** — `/bin/gatk-package-4.6.2.0-spark.jar!com/google/api/client/googleapis/google.jks` (+1 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **ghidra** — `/lib/ghidra/Ghidra/Features/Jython/data/jython-2.7.4/Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` (+1 more) · trusts AAA
- [ ] **graalpy** — `/lib/python3.12/ensurepip/_bundled/pip-24.3.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [x] **gradle** — `/libexec/gradle/lib/plugins/google-api-client-1.34.0.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA — #576575
- [ ] **isabelle** — `/Isabelle2025-2/contrib/vscode_extension-20251205/isabelle-2.0.0.vsix!extension/node-v22.18.0-linux-x64/bin/node` · trusts AAA
- [x] **jabref** — `/lib/jablib.jar!ssl/truststore.jks` (+4 more) · trusts AAA — #577763
- [ ] **jadx** — `/lib/jadx-1.5.6-all.jar!libj2v8_linux_x86_64.so` (+1 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **janusgraph** — `/share/janusgraph/bigtable-hbase-2.x-shaded-1.24.0.jar!com/google/bigtable/repackaged/com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **jigasi** — `/share/jigasi/lib/google-api-client-1.34.0.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **jython** — `/jython.jar!Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [ ] **maestro** — `/lib/selenium-manager-4.40.0.jar!org/openqa/selenium/manager/linux/selenium-manager` (+2 more)
- [ ] **maptool** — `/share/maptool/webrtc-java-0.9.0-linux-x86_64.jar!libwebrtc-java.so` · stale bundle, no ECC G3 · trusts AAA
- [ ] **mission-planner** — `/opt/mission-planner/lib/ensurepip/_bundled/pip-18.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · stale bundle, no ECC G3 · trusts AAA
- [ ] **mucommander** — `/share/mucommander/bundle/mucommander-protocol-gcs-1.5.2.jar!com/google/api/client/googleapis/google.jks` (+1 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **nifi** — `/lib/nifi-gcp-nar-1.28.1.nar!META-INF/bundled-dependencies/google-api-client-2.7.0.jar!com/google/api/client/googleapis/google.jks` (+1 more) · trusts AAA
- [ ] **nzbhydra2** — `/lib/nzbhydra2/lib/core-8.8.1-exec.jar!BOOT-INF/classes/cacerts` · stale bundle, no ECC G3 · trusts AAA
- [ ] **openrefine** — `/lib/webapp/extensions/jython/module/MOD-INF/lib/jython-standalone-2.7.4.jar!Lib/ensurepip/_bundled/pip-19.1-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [ ] **opensearch** — `/plugins/opensearch-ml/tokenizers-0.31.1.jar!native/lib/win-x86_64/cpu/tokenizers.dll` (+3 more) · trusts AAA
- [ ] **pacu** — `/pacu-1.6.2-py3-none-any.whl!pacu/modules/iam__privesc_scan/lambda.zip!pip/_vendor/certifi/cacert.pem` (+3 more) · stale bundle, no ECC G3 · trusts AAA
- [ ] **picard-tools** — `/libexec/picard/picard.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **pig** — `/lib/jython-standalone-2.7.0.jar!Lib/ensurepip/_bundled/pip-1.6-py2.py3-none-any.whl!pip/_vendor/requests/cacert.pem` · stale bundle, no ECC G3 · trusts AAA
- [x] **pipenv** — `/pipenv-2026.5.1-py3-none-any.whl!pipenv/patched/pip/_vendor/certifi/cacert.pem` — #578553
- [x] **pur** — `/pur-7.4.0-py3-none-any.whl!pur/packages/pip/_vendor/certifi/cacert.pem` · trusts AAA — #578141
- [ ] **pypy** — `/lib-python/2.7/ensurepip/_bundled/pip-20.0.2-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [ ] **pypy3.10** — `/lib-python/3/ensurepip/_bundled/pip-23.0.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [ ] **pypy3.11** — `/lib-python/3/ensurepip/_bundled/pip-24.0-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` · trusts AAA
- [x] **python3** — `/lib/python3.11/ensurepip/_bundled/pip-24.0-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` (+7 more) · trusts AAA — #576524
- [x] **python3-minimal** — `/lib/python3.13/ensurepip/_bundled/pip-26.2.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` — #576524
- [x] **python3Packages.aliyun-python-sdk-core** — `/aliyun_python_sdk_core-2.16.0-py3-none-any.whl!aliyunsdkcore/vendored/requests/packages/certifi/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #577578
- [ ] **python3Packages.botocore** — `/botocore-1.42.31-py3-none-any.whl!botocore/cacert.pem` · stale bundle, no ECC G3 · trusts AAA
- [ ] **python3Packages.cryptodatahub** — `/cryptodatahub-1.5.0-py3-none-any.whl!cryptodatahub/common/root-certificate.json` · trusts AAA
- [ ] **python3Packages.css-inline** — `/css_inline-0.20.2-cp39-abi3-linux_x86_64.whl!css_inline/css_inline.abi3.so` (+1 more)
- [ ] **python3Packages.deltalake** — `/deltalake-1.4.2-cp310-abi3-linux_x86_64.whl!deltalake/_internal.abi3.so` (+1 more)
- [ ] **python3Packages.grpcio** — `/grpcio-1.80.0-cp313-cp313-linux_x86_64.whl!grpc/_cython/_credentials/roots.pem` (+3 more) · trusts AAA
- [ ] **python3Packages.httplib2** — `/httplib2-0.32.0-py3-none-any.whl!httplib2/cacerts.txt` · stale bundle, no ECC G3 · trusts AAA
- [ ] **python3Packages.kaleido** — `/kaleido-0.2.1-py2.py3-none-manylinux1_x86_64.whl!kaleido/executable/bin/kaleido` (+3 more) · trusts AAA
- [ ] **python3Packages.lancedb** — `/lancedb-0.32.0-cp39-abi3-linux_x86_64.whl!lancedb/_lancedb.abi3.so` (+1 more)
- [ ] **python3Packages.mscerts** — `/mscerts-2026.4.30-py3-none-any.whl!mscerts/cacert.pem` · trusts AAA
- [ ] **python3Packages.onepassword-sdk** — `/onepassword_sdk-0.4.0-cp313-cp313-linux_x86_64.whl!onepassword_sdk-0.4.0.data/purelib/onepassword/lib/x86_64/libop_uniffi_core.so` (+3 more)
- [ ] **python3Packages.openai-harmony** — `/openai_harmony-0.0.8-cp38-abi3-linux_x86_64.whl!openai_harmony/openai_harmony.abi3.so` (+1 more) · trusts AAA
- [ ] **python3Packages.opendal** — `/opendal-0.45.2-cp313-cp313-linux_x86_64.whl!opendal/_opendal.cpython-313-x86_64-linux-gnu.so` (+3 more)
- [ ] **python3Packages.outlines-core** — `/outlines_core-0.2.14-cp314-cp314-linux_x86_64.whl!outlines_core/outlines_core.cpython-314-x86_64-linux-gnu.so` (+3 more)
- [ ] **python3Packages.pdf-oxide** — `/pdf_oxide-0.3.47-cp38-abi3-linux_x86_64.whl!pdf_oxide/pdf_oxide.abi3.so` (+1 more)
- [x] **python3Packages.pex** — `/pex-2.38.1-py2.py3-none-any.whl!pex/vendor/_vendored/pip/pip/_vendor/certifi/cacert.pem` · trusts AAA — #578576
- [ ] **python3Packages.pip** — `/pip-25.3-py3-none-any.whl!pip/_vendor/certifi/cacert.pem`
- [ ] **python3Packages.primp** — `/primp-1.3.0-cp310-abi3-linux_x86_64.whl!primp/primp.abi3.so` (+1 more)
- [ ] **python3Packages.pyiceberg-core** — `/pyiceberg_core-0.9.1-cp310-abi3-linux_x86_64.whl!pyiceberg_core/pyiceberg_core_rust.abi3.so` (+1 more)
- [ ] **python3Packages.pylance** — `/pylance-6.0.1-cp39-abi3-linux_x86_64.whl!lance/lance.abi3.so` (+1 more)
- [ ] **python3Packages.pywebtransport** — `/pywebtransport-0.16.1-cp312-abi3-linux_x86_64.whl!pywebtransport/_wtransport.abi3.so` (+1 more)
- [ ] **python3Packages.qcs-api-client-common** — `/qcs_api_client_common-0.15.0-cp313-cp313-linux_x86_64.whl!qcs_api_client_common/_qcs_api_client_common.cpython-313-x86_64-linux-gnu.so` (+3 more)
- [ ] **python3Packages.qcs-sdk-python** — `/qcs_sdk_python-0.26.1-cp313-cp313-linux_x86_64.whl!qcs_sdk/_qcs_sdk.cpython-313-x86_64-linux-gnu.so` (+3 more)
- [x] **python3Packages.raven** — `/raven-6.10.0-py2.py3-none-any.whl!raven/data/cacert.pem` · stale bundle, no ECC G3 · trusts AAA — #577134
- [ ] **python3Packages.rerun-sdk** — `/rerun_sdk-0.32.2-cp310-abi3-linux_x86_64.whl!rerun_bindings/rerun_bindings.abi3.so` (+1 more)
- [ ] **python3Packages.solders** — `/solders-0.27.1-cp38-abi3-linux_x86_64.whl!solders/solders.abi3.so` (+1 more)
- [x] **python3Packages.stripe** — `/stripe-15.1.0-py3-none-any.whl!stripe/data/ca-certificates.crt` — #577579
- [ ] **python3Packages.tree-sitter-language-pack** — `/tree_sitter_language_pack-1.4.1-cp310-abi3-linux_x86_64.whl!tree_sitter_language_pack/_native.abi3.so` (+1 more)
- [ ] **python3Packages.vegafusion** — `/vegafusion-2.0.3-cp39-abi3-linux_x86_64.whl!vegafusion/_vegafusion.abi3.so` (+1 more)
- [x] **python3Packages.virtualenv** — `/lib/python3.14/site-packages/virtualenv/seed/wheels/embed/pip-25.3-py3-none-any.whl!pip/_vendor/certifi/cacert.pem` (+5 more) · trusts AAA — #576573
- [ ] **python3Packages.vl-convert-python** — `/vl_convert_python-1.9.0-cp37-abi3-linux_x86_64.whl!vl_convert/vl_convert.abi3.so` (+1 more) · trusts AAA
- [ ] **python3Packages.wasmtime** — `/wasmtime-45.0.0-py3-none-any.whl!wasmtime/linux-x86_64/_libwasmtime.so` (+1 more) · trusts AAA
- [x] **python3Packages.wassima** — `/wassima-2.1.0-py3-none-any.whl!wassima/_os/_embed.py` — #578891
- [ ] **python3Packages.zenoh** — `/eclipse_zenoh-1.9.0-cp39-abi3-linux_x86_64.whl!zenoh/zenoh.abi3.so` (+1 more)
- [ ] **quantomatic** — `/libexec/quantomatic/quantomatic.jar!Lib/ensurepip/_bundled/pip-1.6-py2.py3-none-any.whl!pip/_vendor/requests/cacert.pem` · stale bundle, no ECC G3 · trusts AAA
- [ ] **renode** — `/lib/renode/Lib/ensurepip/_bundled/pip-19.2.3-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` (+12 more) · trusts AAA
- [ ] **renode-unstable** — `/libexec/renode/bin/Lib/ensurepip/_bundled/pip-19.2.3-py2.py3-none-any.whl!pip/_vendor/certifi/cacert.pem` (+12 more) · trusts AAA
- [ ] **schemacrawler** — `/lib/snowflake-jdbc-4.0.1.jar!net/snowflake/client/jdbc/internal/google/api/client/googleapis/google.jks` (+1 more) · trusts AAA
- [ ] **spotube** — `/share/spotube/data/flutter_assets/packages/flutter_new_pipe_extractor/assets/NewPipeCLI-linux-x64.zip!NewPipeCLI` (+1 more) · trusts AAA
- [ ] **stirling-pdf** — `/share/stirling-pdf/Stirling-PDF.jar!BOOT-INF/classes/certdata.txt` · trusts AAA
- [ ] **stirling-pdf-desktop** — `/lib/Stirling PDF/libs/stirling-pdf-2.14.3.jar!BOOT-INF/classes/certdata.txt` · trusts AAA
- [ ] **traccar** — `/lib/google-api-client-2.7.2.jar!com/google/api/client/googleapis/google.jks` · stale bundle, no ECC G3 · trusts AAA
- [ ] **zap** — `/share/zap/plugin/webdriverlinux-release-169.zap!webdriver/linux/64/chromedriver` (+3 more)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576542
