From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: CA bundles inside wheels, jars and zips
Date: Sun, 25 Oct 2026 12:31:03 +0000
Message-ID: <576542.c6397662853@nixpkgs.nixlore.dev>
In-Reply-To: <576542@nixpkgs.nixlore.dev>
References: <576542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576542#issuecomment-6397662853
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the scanner on my nix profile and it detected `texlive.infra` and `pycharm` which I believe are not yet tracked:
```
$ nix --extra-experimental-features 'nix-command flakes' run github:zimbatm/nix-cacert-scan -- /home/dev/.nix-profile
patterns: 309
files=81234 bytes=7389167746 findings=117
texlive.infra-76780-tlpdb-78234-tlpkg	/installer/curl/curl-ca-bundle.crt	141 roots	ECC G3
pycharm-2026.2.3	/pycharm/plugins/code-provenance/lib/chatter-native/linux-x86_64/chatter	99 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/jcef-plugin/jcef/libcef.so	128 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/platform-daemon-plugin/jetbrainsd_linux_x86_64.tar.gz!gunzip	97 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/platform-daemon-plugin/jetbrainsd_linux_x86_64.tar.gz!gunzip!jetbrainsd/bin/jetbrainsd	97 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/python-ce/helpers/pip-25.0.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem	143 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/python-ce/helpers/virtualenv-py3.pyz!virtualenv/seed/wheels/embed/pip-25.0.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem	143 roots	ECC G3,AAA
pycharm-2026.2.3	/pycharm/plugins/python-ce/helpers/virtualenv-py3.pyz!virtualenv/seed/wheels/embed/pip-26.0.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem	133 roots	ECC G3
deno-2.9.7	/bin/deno	144 roots	ECC G3,AAA
python3-3.14.8	/lib/python3.14/ensurepip/_bundled/pip-26.2.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem	115 roots	ECC G3
jetbrains-jdk-25.0.3-b508.4	/lib/openjdk/lib/security/cacerts	97 roots	ECC G3,AAA
claude-code-2.1.308	/bin/.claude-wrapped	114 roots
```
