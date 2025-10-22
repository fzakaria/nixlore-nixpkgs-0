From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Wed, 22 Oct 2025 13:54:06 +0000
Message-ID: <454559.patch.065def54ed70@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559/commits/065def54ed70d0da7a08581fee01881c9551c322
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acquire/package.nix           |  14 +
 pkgs/by-name/ac/actdiag/package.nix           |  14 +
 pkgs/by-name/ai/aioblescan/package.nix        |  14 +
 pkgs/by-name/an/androguard/package.nix        |  14 +
 pkgs/by-name/an/ansi2html/package.nix         |  14 +
 pkgs/by-name/an/ansible-builder/package.nix   |  14 +
 pkgs/by-name/an/ansible_2_19/package.nix      |  14 +
 pkgs/by-name/an/anybadge/package.nix          |  14 +
 pkgs/by-name/ao/aocd/package.nix              |  14 +
 pkgs/by-name/ap/apprise/package.nix           |  14 +
 pkgs/by-name/ar/arelle/package.nix            |  14 +
 pkgs/by-name/ar/argparse-manpage/package.nix  |  14 +
 pkgs/by-name/au/auditwheel/package.nix        |  14 +
 pkgs/by-name/au/autoflake/package.nix         |  14 +
 pkgs/by-name/aw/aws-adfs/package.nix          |  14 +
 pkgs/by-name/ba/bandit/package.nix            |  14 +
 pkgs/by-name/ba/barbicanclient/package.nix    |  14 +
 pkgs/by-name/ba/basedmypy/package.nix         |  14 +
 pkgs/by-name/be/beancount-black/package.nix   |  14 +
 pkgs/by-name/be/beancount/package.nix         |  14 +
 pkgs/by-name/be/beancount_2/package.nix       |  14 +
 pkgs/by-name/be/beanhub-cli/package.nix       |  14 +
 pkgs/by-name/be/beanquery/package.nix         |  14 +
 pkgs/by-name/be/beautysh/package.nix          |  14 +
 pkgs/by-name/be/behave/package.nix            |  14 +
 pkgs/by-name/bi/biliass/package.nix           |  14 +
 pkgs/by-name/bl/black-macchiato/package.nix   |  14 +
 pkgs/by-name/bl/black/package.nix             |  14 +
 pkgs/by-name/bl/blacken-docs/package.nix      |  14 +
 pkgs/by-name/bl/blockdiag/package.nix         |  14 +
 pkgs/by-name/bl/blocksat-cli/package.nix      |  14 +
 pkgs/by-name/bl/bloodhound-py/package.nix     |  14 +
 pkgs/by-name/br/breezy/package.nix            |  14 +
 pkgs/by-name/bu/buildcatrust/package.nix      |  14 +
 pkgs/by-name/bu/bump2version/package.nix      |  14 +
 pkgs/by-name/bu/bundlewrap/package.nix        |  14 +
 pkgs/by-name/cd/cdxj-indexer/package.nix      |  14 +
 pkgs/by-name/ce/certipy/package.nix           |  14 +
 pkgs/by-name/cf/cffconvert/package.nix        |  14 +
 pkgs/by-name/ci/circus/package.nix            |  14 +
 pkgs/by-name/cl/cleanit/package.nix           |  14 +
 pkgs/by-name/cl/clevercsv/package.nix         |  14 +
 pkgs/by-name/cl/clickgen/package.nix          |  14 +
 pkgs/by-name/cl/clickhouse-cli/package.nix    |  14 +
 pkgs/by-name/co/coconut/package.nix           |  14 +
 pkgs/by-name/co/coloredlogs/package.nix       |  14 +
 pkgs/by-name/co/cookiecutter/package.nix      |  14 +
 pkgs/by-name/co/corsair/package.nix           |  14 +
 pkgs/by-name/co/cot/package.nix               |  14 +
 pkgs/by-name/cr/credstash/package.nix         |  14 +
 pkgs/by-name/cr/crossplane/package.nix        |  14 +
 .../by-name/cs/css-html-js-minify/package.nix |  14 +
 pkgs/by-name/cs/csv2md/package.nix            |  14 +
 pkgs/by-name/cv/cve/package.nix               |  14 +
 pkgs/by-name/da/dataclass-wizard/package.nix  |  14 +
 pkgs/by-name/da/datalad-gooey/package.nix     |  14 +
 pkgs/by-name/da/datalad/package.nix           |  14 +
 pkgs/by-name/da/datasette/package.nix         |  14 +
 pkgs/by-name/db/dbt/package.nix               |  14 +
 pkgs/by-name/de/deep-translator/package.nix   |  14 +
 pkgs/by-name/de/deepdiff/package.nix          |  14 +
 pkgs/by-name/de/dehinter/package.nix          |  14 +
 pkgs/by-name/de/detect-secrets/package.nix    |  14 +
 pkgs/by-name/di/diceware/package.nix          |  14 +
 pkgs/by-name/di/dinghy/package.nix            |  14 +
 pkgs/by-name/dk/dkimpy/package.nix            |  14 +
 pkgs/by-name/dn/dnf-plugins-core/package.nix  |  14 +
 pkgs/by-name/do/docutils/package.nix          |  14 +
 pkgs/by-name/do/dodgy/package.nix             |  14 +
 pkgs/by-name/do/doit/package.nix              |  14 +
 pkgs/by-name/do/dot2tex/package.nix           |  14 +
 pkgs/by-name/du/duden/package.nix             |  14 +
 pkgs/by-name/ea/easyocr/package.nix           |  14 +
 pkgs/by-name/ex/executor/package.nix          |  14 +
 pkgs/by-name/fa/fabric/package.nix            |  14 +
 pkgs/by-name/fi/filecheck/package.nix         |  14 +
 pkgs/by-name/fo/font-v/package.nix            |  14 +
 pkgs/by-name/fo/fontbakery/package.nix        |  14 +
 pkgs/by-name/fo/foxdot/package.nix            |  14 +
 pkgs/by-name/ga/gawd/package.nix              |  14 +
 pkgs/by-name/gd/gdown/package.nix             |  14 +
 pkgs/by-name/gh/ghp-import/package.nix        |  14 +
 pkgs/by-name/gh/ghrepo-stats/package.nix      |  14 +
 .../by-name/gi/gibberish-detector/package.nix |  14 +
 pkgs/by-name/gi/gistyc/package.nix            |  14 +
 pkgs/by-name/gi/git-filter-repo/package.nix   |  14 +
 pkgs/by-name/gi/git-revise/package.nix        |  14 +
 pkgs/by-name/gi/github-to-sqlite/package.nix  |  14 +
 pkgs/by-name/gl/glanceclient/package.nix      |  14 +
 .../go/google-compute-engine/package.nix      |  14 +
 pkgs/by-name/gp/gprof2dot/package.nix         |  14 +
 pkgs/by-name/gr/griffe/package.nix            |  14 +
 pkgs/by-name/gr/gruut-ipa/package.nix         |  14 +
 pkgs/by-name/gr/gruut/package.nix             |  14 +
 pkgs/by-name/gv/gvm-tools/package.nix         |  14 +
 pkgs/by-name/ha/hachoir/package.nix           |  14 +
 pkgs/by-name/ha/hassil/package.nix            |  14 +
 pkgs/by-name/he/heatclient/package.nix        |  14 +
 pkgs/by-name/hj/hjson/package.nix             |  14 +
 pkgs/by-name/hl/hledger-utils/package.nix     |  14 +
 pkgs/by-name/ho/hocr-tools/package.nix        |  14 +
 pkgs/by-name/hp/hpccm/package.nix             |  14 +
 pkgs/by-name/ht/httpie/package.nix            |  14 +
 pkgs/by-name/hu/humanfriendly/package.nix     |  14 +
 pkgs/by-name/hw/hwi/package.nix               |  14 +
 pkgs/by-name/hy/hy/package.nix                |  14 +
 pkgs/by-name/hy/hyperglot/package.nix         |  14 +
 pkgs/by-name/i-/i-pi/package.nix              |  14 +
 pkgs/by-name/id/idasen/package.nix            |  14 +
 pkgs/by-name/im/img2pdf/package.nix           |  14 +
 pkgs/by-name/in/indexed-bzip2/package.nix     |  14 +
 .../in/intensity-normalization/package.nix    |  14 +
 pkgs/by-name/in/internetarchive/package.nix   |  14 +
 pkgs/by-name/io/iocextract/package.nix        |  14 +
 pkgs/by-name/io/iocsearcher/package.nix       |  14 +
 pkgs/by-name/ir/ironicclient/package.nix      |  14 +
 pkgs/by-name/j2/j2cli/package.nix             |  14 +
 pkgs/by-name/j2/j2lint/package.nix            |  14 +
 pkgs/by-name/jc/jc/package.nix                |  14 +
 pkgs/by-name/je/jello/package.nix             |  14 +
 .../je/jenkins-job-builder/package.nix        |  14 +
 pkgs/by-name/jp/jpylyzer/package.nix          |  14 +
 pkgs/by-name/js/jsbeautifier/package.nix      |  14 +
 .../js/json-schema-for-humans/package.nix     |  14 +
 pkgs/by-name/ka/kaggle/package.nix            |  14 +
 pkgs/by-name/ke/keepkey-agent/package.nix     |  14 +
 pkgs/by-name/kl/klaus/package.nix             |  14 +
 pkgs/by-name/la/latex2mathml/package.nix      |  14 +
 pkgs/by-name/ld/ldapdomaindump/package.nix    |  14 +
 pkgs/by-name/le/leanblueprint/package.nix     |  14 +
 pkgs/by-name/le/ledger-agent/package.nix      |  14 +
 pkgs/by-name/le/lexicon/package.nix           |  14 +
 pkgs/by-name/li/libfx2/package.nix            |  14 +
 pkgs/by-name/li/libretranslate/package.nix    |  14 +
 pkgs/by-name/li/liquidctl/package.nix         |  14 +
 pkgs/by-name/li/lit/package.nix               |  14 +
 pkgs/by-name/lu/luddite/package.nix           |  14 +
 pkgs/by-name/m2/m2r/package.nix               |  14 +
 pkgs/by-name/ma/maestral/package.nix          |  14 +
 pkgs/by-name/ma/magic-wormhole/package.nix    |  14 +
 pkgs/by-name/ma/magika/package.nix            |  14 +
 pkgs/by-name/ma/magnumclient/package.nix      |  14 +
 pkgs/by-name/ma/manilaclient/package.nix      |  14 +
 pkgs/by-name/ma/marimo/package.nix            |  14 +
 pkgs/by-name/ma/materialx/package.nix         |  14 +
 pkgs/by-name/ma/maubot/package.nix            |  14 +
 pkgs/by-name/mc/mcstatus/package.nix          |  14 +
 pkgs/by-name/md/md2gemini/package.nix         |  14 +
 pkgs/by-name/md/md2pdf/package.nix            |  14 +
 pkgs/by-name/mi/minari/package.nix            |  14 +
 pkgs/by-name/mi/mistralclient/package.nix     |  14 +
 pkgs/by-name/mi/mitmproxy/package.nix         |  14 +
 pkgs/by-name/mk/mkdocs/package.nix            |  14 +
 pkgs/by-name/mo/molbar/package.nix            |  14 +
 pkgs/by-name/mo/molecule/package.nix          |  14 +
 pkgs/by-name/ms/msoffcrypto-tool/package.nix  |  14 +
 pkgs/by-name/mu/mullvad-closest/package.nix   |  14 +
 pkgs/by-name/my/myfitnesspal/package.nix      |  14 +
 pkgs/by-name/my/mygpoclient/package.nix       |  14 +
 pkgs/by-name/my/mypy-protobuf/package.nix     |  14 +
 pkgs/by-name/my/mypy/package.nix              |  14 +
 pkgs/by-name/na/nanoemoji/package.nix         |  14 +
 pkgs/by-name/na/napari/package.nix            |  14 +
 pkgs/by-name/ne/neutronclient/package.nix     |  14 +
 .../ni/nix-prefetch-github/package.nix        |  14 +
 pkgs/by-name/ni/nixpkgs-pytools/package.nix   |  14 +
 pkgs/by-name/no/nodepy-runtime/package.nix    |  14 +
 pkgs/by-name/no/notus-scanner/package.nix     |  14 +
 pkgs/by-name/ns/nsz/package.nix               |  14 +
 pkgs/by-name/nt/nth/package.nix               |  14 +
 pkgs/by-name/nw/nwdiag/package.nix            |  14 +
 pkgs/by-name/oc/ocrmypdf/package.nix          |  14 +
 pkgs/by-name/ol/oletools/package.nix          |  14 +
 pkgs/by-name/om/ome_zarr/package.nix          |  14 +
 .../by-name/on/online-judge-tools/package.nix |  14 +
 pkgs/by-name/op/open-interpreter/package.nix  |  14 +
 pkgs/by-name/op/openai-whisper/package.nix    |  14 +
 pkgs/by-name/op/openai/package.nix            |  14 +
 pkgs/by-name/op/openrazer-daemon/package.nix  |  14 +
 pkgs/by-name/op/openstackclient/package.nix   |  14 +
 pkgs/by-name/pa/papis/package.nix             |  14 +
 pkgs/by-name/pa/patool/package.nix            |  14 +
 pkgs/by-name/pd/pdb2pqr/package.nix           |  14 +
 pkgs/by-name/pd/pdfminer/package.nix          |  14 +
 pkgs/by-name/pg/pgcli/package.nix             |  14 +
 pkgs/by-name/ph/philipstv/package.nix         |  14 +
 pkgs/by-name/pi/pijuice/package.nix           |  14 +
 pkgs/by-name/pi/pinboard/package.nix          |  14 +
 pkgs/by-name/pi/pipx/package.nix              |  14 +
 pkgs/by-name/pi/pixcat/package.nix            |  14 +
 pkgs/by-name/pn/pnglatex/package.nix          |  14 +
 pkgs/by-name/po/powerline/package.nix         |  14 +
 pkgs/by-name/pr/protonup-ng/package.nix       |  14 +
 pkgs/by-name/pw/pwntools/package.nix          |  14 +
 pkgs/by-name/py/py-wacz/package.nix           |  14 +
 pkgs/by-name/py/py65/package.nix              |  14 +
 pkgs/by-name/py/py7zr/package.nix             |  14 +
 pkgs/by-name/py/pycflow2dot/package.nix       |  14 +
 pkgs/by-name/py/pycobertura/package.nix       |  14 +
 pkgs/by-name/py/pycoin/package.nix            |  14 +
 pkgs/by-name/py/pycritty/package.nix          |  14 +
 pkgs/by-name/py/pydeps/package.nix            |  14 +
 pkgs/by-name/py/pyinfra/package.nix           |  14 +
 pkgs/by-name/py/pylint/package.nix            |  14 +
 pkgs/by-name/py/pyocd/package.nix             |  14 +
 pkgs/by-name/py/pypass/package.nix            |  14 +
 pkgs/by-name/py/pypiserver/package.nix        |  14 +
 pkgs/by-name/py/pyprof2calltree/package.nix   |  14 +
 pkgs/by-name/py/pyupgrade/package.nix         |  14 +
 pkgs/by-name/py/pywal/package.nix             |  14 +
 pkgs/by-name/ra/rainbowstream/package.nix     |  14 +
 pkgs/by-name/ra/rapidgzip/package.nix         |  14 +
 pkgs/by-name/ra/ratarmount/package.nix        |  14 +
 pkgs/by-name/re/readmdict/package.nix         |  14 +
 pkgs/by-name/re/remarshal/package.nix         |  14 +
 pkgs/by-name/re/reno/package.nix              |  14 +
 pkgs/by-name/re/reptor/package.nix            |  14 +
 pkgs/by-name/re/reuse/package.nix             |  14 +
 pkgs/by-name/rn/rnginline/package.nix         |  14 +
 pkgs/by-name/ro/ropgadget/package.nix         |  14 +
 pkgs/by-name/rs/rst2pdf/package.nix           |  14 +
 pkgs/by-name/rs/rstcheck/package.nix          |  14 +
 pkgs/by-name/s3/s3-credentials/package.nix    |  14 +
 pkgs/by-name/sa/safety-cli/package.nix        |  14 +
 pkgs/by-name/sc/scalene/package.nix           |  14 +
 pkgs/by-name/sc/scour/package.nix             |  14 +
 pkgs/by-name/sd/sdkmanager/package.nix        |  14 +
 pkgs/by-name/se/semgrep/package.nix           |  14 +
 pkgs/by-name/se/seqdiag/package.nix           |  14 +
 pkgs/by-name/se/sev-snp-measure/package.nix   |  14 +
 pkgs/by-name/sh/shaperglot/package.nix        |  14 +
 pkgs/by-name/sh/shiv/package.nix              |  14 +
 pkgs/by-name/si/sieveshell/package.nix        |  14 +
 pkgs/by-name/sl/slither-analyzer/package.nix  |  14 +
 pkgs/by-name/sn/snscrape/package.nix          |  14 +
 pkgs/by-name/so/socialscan/package.nix        |  14 +
 pkgs/by-name/so/solc-select/package.nix       |  14 +
 pkgs/by-name/sp/speedtest-cli/package.nix     |  14 +
 pkgs/by-name/sp/sphinx-autobuild/package.nix  |  14 +
 pkgs/by-name/sp/sphinx-serve/package.nix      |  14 +
 pkgs/by-name/sp/sphinx/package.nix            |  14 +
 pkgs/by-name/sp/spyder/package.nix            |  14 +
 pkgs/by-name/sq/sqlite-utils/package.nix      |  14 +
 pkgs/by-name/sq/sqlmap/package.nix            |  14 +
 pkgs/by-name/st/staticjinja/package.nix       |  14 +
 pkgs/by-name/st/stm32loader/package.nix       |  14 +
 pkgs/by-name/st/streamlit/package.nix         |  14 +
 pkgs/by-name/su/subzerod/package.nix          |  14 +
 pkgs/by-name/sv/svg2tikz/package.nix          |  14 +
 pkgs/by-name/sw/swiftclient/package.nix       |  14 +
 pkgs/by-name/ta/tabview/package.nix           |  14 +
 pkgs/by-name/ta/taxi-cli/package.nix          |  14 +
 .../te/terminaltexteffects/package.nix        |  14 +
 pkgs/by-name/tr/translatepy/package.nix       |  14 +
 pkgs/by-name/tr/trezor-agent/package.nix      |  14 +
 pkgs/by-name/tr/trezorctl/package.nix         |  14 +
 pkgs/by-name/tr/troveclient/package.nix       |  14 +
 pkgs/by-name/tr/trytond/package.nix           |  14 +
 pkgs/by-name/tt/ttp/package.nix               |  14 +
 pkgs/by-name/tw/twine/package.nix             |  14 +
 pkgs/by-name/ue/ueberzug/package.nix          |  14 +
 pkgs/by-name/uf/ufolint/package.nix           |  14 +
 pkgs/by-name/un/unify/package.nix             |  14 +
 pkgs/by-name/un/unrpa/package.nix             |  14 +
 pkgs/by-name/up/update-dotdee/package.nix     |  14 +
 pkgs/by-name/us/usort/package.nix             |  14 +
 pkgs/by-name/vc/vcard/package.nix             |  14 +
 pkgs/by-name/vd/vdirsyncer/package.nix        |  14 +
 pkgs/by-name/vi/virtualenv-clone/package.nix  |  14 +
 pkgs/by-name/vi/virtualenv/package.nix        |  14 +
 pkgs/by-name/vl/vllm/package.nix              |  14 +
 pkgs/by-name/vn/vncdo/package.nix             |  14 +
 pkgs/by-name/vp/vprof/package.nix             |  14 +
 pkgs/by-name/vy/vyper/package.nix             |  14 +
 pkgs/by-name/wa/watcherclient/package.nix     |  14 +
 pkgs/by-name/we/webssh/package.nix            |  14 +
 pkgs/by-name/wf/wfuzz/package.nix             |  14 +
 pkgs/by-name/wh/whispers/package.nix          |  14 +
 pkgs/by-name/xd/xdot/package.nix              |  14 +
 pkgs/by-name/xk/xkcdpass/package.nix          |  14 +
 pkgs/by-name/xl/xlsx2csv/package.nix          |  14 +
 pkgs/by-name/xm/xml2rfc/package.nix           |  14 +
 pkgs/by-name/ya/yamale/package.nix            |  14 +
 pkgs/by-name/ya/yamllint/package.nix          |  14 +
 pkgs/by-name/ya/yapf/package.nix              |  14 +
 pkgs/by-name/yd/ydiff/package.nix             |  14 +
 pkgs/by-name/yo/youtube-dl-light/package.nix  |  14 +
 pkgs/by-name/yo/youtube-dl/package.nix        |  14 +
 pkgs/by-name/yq/yq/package.nix                |  14 +
 pkgs/by-name/zu/zunclient/package.nix         |  14 +
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               | 562 ------------------
 292 files changed, 4061 insertions(+), 562 deletions(-)
 create mode 100644 pkgs/by-name/ac/acquire/package.nix
 create mode 100644 pkgs/by-name/ac/actdiag/package.nix
 create mode 100644 pkgs/by-name/ai/aioblescan/package.nix
 create mode 100644 pkgs/by-name/an/androguard/package.nix
 create mode 100644 pkgs/by-name/an/ansi2html/package.nix
 create mode 100644 pkgs/by-name/an/ansible-builder/package.nix
 create mode 100644 pkgs/by-name/an/ansible_2_19/package.nix
 create mode 100644 pkgs/by-name/an/anybadge/package.nix
 create mode 100644 pkgs/by-name/ao/aocd/package.nix
 create mode 100644 pkgs/by-name/ap/apprise/package.nix
 create mode 100644 pkgs/by-name/ar/arelle/package.nix
 create mode 100644 pkgs/by-name/ar/argparse-manpage/package.nix
 create mode 100644 pkgs/by-name/au/auditwheel/package.nix
 create mode 100644 pkgs/by-name/au/autoflake/package.nix
 create mode 100644 pkgs/by-name/aw/aws-adfs/package.nix
 create mode 100644 pkgs/by-name/ba/bandit/package.nix
 create mode 100644 pkgs/by-name/ba/barbicanclient/package.nix
 create mode 100644 pkgs/by-name/ba/basedmypy/package.nix
 create mode 100644 pkgs/by-name/be/beancount-black/package.nix
 create mode 100644 pkgs/by-name/be/beancount/package.nix
 create mode 100644 pkgs/by-name/be/beancount_2/package.nix
 create mode 100644 pkgs/by-name/be/beanhub-cli/package.nix
 create mode 100644 pkgs/by-name/be/beanquery/package.nix
 create mode 100644 pkgs/by-name/be/beautysh/package.nix
 create mode 100644 pkgs/by-name/be/behave/package.nix
 create mode 100644 pkgs/by-name/bi/biliass/package.nix
 create mode 100644 pkgs/by-name/bl/black-macchiato/package.nix
 create mode 100644 pkgs/by-name/bl/black/package.nix
 create mode 100644 pkgs/by-name/bl/blacken-docs/package.nix
 create mode 100644 pkgs/by-name/bl/blockdiag/package.nix
 create mode 100644 pkgs/by-name/bl/blocksat-cli/package.nix
 create mode 100644 pkgs/by-name/bl/bloodhound-py/package.nix
 create mode 100644 pkgs/by-name/br/breezy/package.nix
 create mode 100644 pkgs/by-name/bu/buildcatrust/package.nix
 create mode 100644 pkgs/by-name/bu/bump2version/package.nix
 create mode 100644 pkgs/by-name/bu/bundlewrap/package.nix
 create mode 100644 pkgs/by-name/cd/cdxj-indexer/package.nix
 create mode 100644 pkgs/by-name/ce/certipy/package.nix
 create mode 100644 pkgs/by-name/cf/cffconvert/package.nix
 create mode 100644 pkgs/by-name/ci/circus/package.nix
 create mode 100644 pkgs/by-name/cl/cleanit/package.nix
 create mode 100644 pkgs/by-name/cl/clevercsv/package.nix
 create mode 100644 pkgs/by-name/cl/clickgen/package.nix
 create mode 100644 pkgs/by-name/cl/clickhouse-cli/package.nix
 create mode 100644 pkgs/by-name/co/coconut/package.nix
 create mode 100644 pkgs/by-name/co/coloredlogs/package.nix
 create mode 100644 pkgs/by-name/co/cookiecutter/package.nix
 create mode 100644 pkgs/by-name/co/corsair/package.nix
 create mode 100644 pkgs/by-name/co/cot/package.nix
 create mode 100644 pkgs/by-name/cr/credstash/package.nix
 create mode 100644 pkgs/by-name/cr/crossplane/package.nix
 create mode 100644 pkgs/by-name/cs/css-html-js-minify/package.nix
 create mode 100644 pkgs/by-name/cs/csv2md/package.nix
 create mode 100644 pkgs/by-name/cv/cve/package.nix
 create mode 100644 pkgs/by-name/da/dataclass-wizard/package.nix
 create mode 100644 pkgs/by-name/da/datalad-gooey/package.nix
 create mode 100644 pkgs/by-name/da/datalad/package.nix
 create mode 100644 pkgs/by-name/da/datasette/package.nix
 create mode 100644 pkgs/by-name/db/dbt/package.nix
 create mode 100644 pkgs/by-name/de/deep-translator/package.nix
 create mode 100644 pkgs/by-name/de/deepdiff/package.nix
 create mode 100644 pkgs/by-name/de/dehinter/package.nix
 create mode 100644 pkgs/by-name/de/detect-secrets/package.nix
 create mode 100644 pkgs/by-name/di/diceware/package.nix
 create mode 100644 pkgs/by-name/di/dinghy/package.nix
 create mode 100644 pkgs/by-name/dk/dkimpy/package.nix
 create mode 100644 pkgs/by-name/dn/dnf-plugins-core/package.nix
 create mode 100644 pkgs/by-name/do/docutils/package.nix
 create mode 100644 pkgs/by-name/do/dodgy/package.nix
 create mode 100644 pkgs/by-name/do/doit/package.nix
 create mode 100644 pkgs/by-name/do/dot2tex/package.nix
 create mode 100644 pkgs/by-name/du/duden/package.nix
 create mode 100644 pkgs/by-name/ea/easyocr/package.nix
 create mode 100644 pkgs/by-name/ex/executor/package.nix
 create mode 100644 pkgs/by-name/fa/fabric/package.nix
 create mode 100644 pkgs/by-name/fi/filecheck/package.nix
 create mode 100644 pkgs/by-name/fo/font-v/package.nix
 create mode 100644 pkgs/by-name/fo/fontbakery/package.nix
 create mode 100644 pkgs/by-name/fo/foxdot/package.nix
 create mode 100644 pkgs/by-name/ga/gawd/package.nix
 create mode 100644 pkgs/by-name/gd/gdown/package.nix
 create mode 100644 pkgs/by-name/gh/ghp-import/package.nix
 create mode 100644 pkgs/by-name/gh/ghrepo-stats/package.nix
 create mode 100644 pkgs/by-name/gi/gibberish-detector/package.nix
 create mode 100644 pkgs/by-name/gi/gistyc/package.nix
 create mode 100644 pkgs/by-name/gi/git-filter-repo/package.nix
 create mode 100644 pkgs/by-name/gi/git-revise/package.nix
 create mode 100644 pkgs/by-name/gi/github-to-sqlite/package.nix
 create mode 100644 pkgs/by-name/gl/glanceclient/package.nix
 create mode 100644 pkgs/by-name/go/google-compute-engine/package.nix
 create mode 100644 pkgs/by-name/gp/gprof2dot/package.nix
 create mode 100644 pkgs/by-name/gr/griffe/package.nix
 create mode 100644 pkgs/by-name/gr/gruut-ipa/package.nix
 create mode 100644 pkgs/by-name/gr/gruut/package.nix
 create mode 100644 pkgs/by-name/gv/gvm-tools/package.nix
 create mode 100644 pkgs/by-name/ha/hachoir/package.nix
 create mode 100644 pkgs/by-name/ha/hassil/package.nix
 create mode 100644 pkgs/by-name/he/heatclient/package.nix
 create mode 100644 pkgs/by-name/hj/hjson/package.nix
 create mode 100644 pkgs/by-name/hl/hledger-utils/package.nix
 create mode 100644 pkgs/by-name/ho/hocr-tools/package.nix
 create mode 100644 pkgs/by-name/hp/hpccm/package.nix
 create mode 100644 pkgs/by-name/ht/httpie/package.nix
 create mode 100644 pkgs/by-name/hu/humanfriendly/package.nix
 create mode 100644 pkgs/by-name/hw/hwi/package.nix
 create mode 100644 pkgs/by-name/hy/hy/package.nix
 create mode 100644 pkgs/by-name/hy/hyperglot/package.nix
 create mode 100644 pkgs/by-name/i-/i-pi/package.nix
 create mode 100644 pkgs/by-name/id/idasen/package.nix
 create mode 100644 pkgs/by-name/im/img2pdf/package.nix
 create mode 100644 pkgs/by-name/in/indexed-bzip2/package.nix
 create mode 100644 pkgs/by-name/in/intensity-normalization/package.nix
 create mode 100644 pkgs/by-name/in/internetarchive/package.nix
 create mode 100644 pkgs/by-name/io/iocextract/package.nix
 create mode 100644 pkgs/by-name/io/iocsearcher/package.nix
 create mode 100644 pkgs/by-name/ir/ironicclient/package.nix
 create mode 100644 pkgs/by-name/j2/j2cli/package.nix
 create mode 100644 pkgs/by-name/j2/j2lint/package.nix
 create mode 100644 pkgs/by-name/jc/jc/package.nix
 create mode 100644 pkgs/by-name/je/jello/package.nix
 create mode 100644 pkgs/by-name/je/jenkins-job-builder/package.nix
 create mode 100644 pkgs/by-name/jp/jpylyzer/package.nix
 create mode 100644 pkgs/by-name/js/jsbeautifier/package.nix
 create mode 100644 pkgs/by-name/js/json-schema-for-humans/package.nix
 create mode 100644 pkgs/by-name/ka/kaggle/package.nix
 create mode 100644 pkgs/by-name/ke/keepkey-agent/package.nix
 create mode 100644 pkgs/by-name/kl/klaus/package.nix
 create mode 100644 pkgs/by-name/la/latex2mathml/package.nix
 create mode 100644 pkgs/by-name/ld/ldapdomaindump/package.nix
 create mode 100644 pkgs/by-name/le/leanblueprint/package.nix
 create mode 100644 pkgs/by-name/le/ledger-agent/package.nix
 create mode 100644 pkgs/by-name/le/lexicon/package.nix
 create mode 100644 pkgs/by-name/li/libfx2/package.nix
 create mode 100644 pkgs/by-name/li/libretranslate/package.nix
 create mode 100644 pkgs/by-name/li/liquidctl/package.nix
 create mode 100644 pkgs/by-name/li/lit/package.nix
 create mode 100644 pkgs/by-name/lu/luddite/package.nix
 create mode 100644 pkgs/by-name/m2/m2r/package.nix
 create mode 100644 pkgs/by-name/ma/maestral/package.nix
 create mode 100644 pkgs/by-name/ma/magic-wormhole/package.nix
 create mode 100644 pkgs/by-name/ma/magika/package.nix
 create mode 100644 pkgs/by-name/ma/magnumclient/package.nix
 create mode 100644 pkgs/by-name/ma/manilaclient/package.nix
 create mode 100644 pkgs/by-name/ma/marimo/package.nix
 create mode 100644 pkgs/by-name/ma/materialx/package.nix
 create mode 100644 pkgs/by-name/ma/maubot/package.nix
 create mode 100644 pkgs/by-name/mc/mcstatus/package.nix
 create mode 100644 pkgs/by-name/md/md2gemini/package.nix
 create mode 100644 pkgs/by-name/md/md2pdf/package.nix
 create mode 100644 pkgs/by-name/mi/minari/package.nix
 create mode 100644 pkgs/by-name/mi/mistralclient/package.nix
 create mode 100644 pkgs/by-name/mi/mitmproxy/package.nix
 create mode 100644 pkgs/by-name/mk/mkdocs/package.nix
 create mode 100644 pkgs/by-name/mo/molbar/package.nix
 create mode 100644 pkgs/by-name/mo/molecule/package.nix
 create mode 100644 pkgs/by-name/ms/msoffcrypto-tool/package.nix
 create mode 100644 pkgs/by-name/mu/mullvad-closest/package.nix
 create mode 100644 pkgs/by-name/my/myfitnesspal/package.nix
 create mode 100644 pkgs/by-name/my/mygpoclient/package.nix
 create mode 100644 pkgs/by-name/my/mypy-protobuf/package.nix
 create mode 100644 pkgs/by-name/my/mypy/package.nix
 create mode 100644 pkgs/by-name/na/nanoemoji/package.nix
 create mode 100644 pkgs/by-name/na/napari/package.nix
 create mode 100644 pkgs/by-name/ne/neutronclient/package.nix
 create mode 100644 pkgs/by-name/ni/nix-prefetch-github/package.nix
 create mode 100644 pkgs/by-name/ni/nixpkgs-pytools/package.nix
 create mode 100644 pkgs/by-name/no/nodepy-runtime/package.nix
 create mode 100644 pkgs/by-name/no/notus-scanner/package.nix
 create mode 100644 pkgs/by-name/ns/nsz/package.nix
 create mode 100644 pkgs/by-name/nt/nth/package.nix
 create mode 100644 pkgs/by-name/nw/nwdiag/package.nix
 create mode 100644 pkgs/by-name/oc/ocrmypdf/package.nix
 create mode 100644 pkgs/by-name/ol/oletools/package.nix
 create mode 100644 pkgs/by-name/om/ome_zarr/package.nix
 create mode 100644 pkgs/by-name/on/online-judge-tools/package.nix
 create mode 100644 pkgs/by-name/op/open-interpreter/package.nix
 create mode 100644 pkgs/by-name/op/openai-whisper/package.nix
 create mode 100644 pkgs/by-name/op/openai/package.nix
 create mode 100644 pkgs/by-name/op/openrazer-daemon/package.nix
 create mode 100644 pkgs/by-name/op/openstackclient/package.nix
 create mode 100644 pkgs/by-name/pa/papis/package.nix
 create mode 100644 pkgs/by-name/pa/patool/package.nix
 create mode 100644 pkgs/by-name/pd/pdb2pqr/package.nix
 create mode 100644 pkgs/by-name/pd/pdfminer/package.nix
 create mode 100644 pkgs/by-name/pg/pgcli/package.nix
 create mode 100644 pkgs/by-name/ph/philipstv/package.nix
 create mode 100644 pkgs/by-name/pi/pijuice/package.nix
 create mode 100644 pkgs/by-name/pi/pinboard/package.nix
 create mode 100644 pkgs/by-name/pi/pipx/package.nix
 create mode 100644 pkgs/by-name/pi/pixcat/package.nix
 create mode 100644 pkgs/by-name/pn/pnglatex/package.nix
 create mode 100644 pkgs/by-name/po/powerline/package.nix
 create mode 100644 pkgs/by-name/pr/protonup-ng/package.nix
 create mode 100644 pkgs/by-name/pw/pwntools/package.nix
 create mode 100644 pkgs/by-name/py/py-wacz/package.nix
 create mode 100644 pkgs/by-name/py/py65/package.nix
 create mode 100644 pkgs/by-name/py/py7zr/package.nix
 create mode 100644 pkgs/by-name/py/pycflow2dot/package.nix
 create mode 100644 pkgs/by-name/py/pycobertura/package.nix
 create mode 100644 pkgs/by-name/py/pycoin/package.nix
 create mode 100644 pkgs/by-name/py/pycritty/package.nix
 create mode 100644 pkgs/by-name/py/pydeps/package.nix
 create mode 100644 pkgs/by-name/py/pyinfra/package.nix
 create mode 100644 pkgs/by-name/py/pylint/package.nix
 create mode 100644 pkgs/by-name/py/pyocd/package.nix
 create mode 100644 pkgs/by-name/py/pypass/package.nix
 create mode 100644 pkgs/by-name/py/pypiserver/package.nix
 create mode 100644 pkgs/by-name/py/pyprof2calltree/package.nix
 create mode 100644 pkgs/by-name/py/pyupgrade/package.nix
 create mode 100644 pkgs/by-name/py/pywal/package.nix
 create mode 100644 pkgs/by-name/ra/rainbowstream/package.nix
 create mode 100644 pkgs/by-name/ra/rapidgzip/package.nix
 create mode 100644 pkgs/by-name/ra/ratarmount/package.nix
 create mode 100644 pkgs/by-name/re/readmdict/package.nix
 create mode 100644 pkgs/by-name/re/remarshal/package.nix
 create mode 100644 pkgs/by-name/re/reno/package.nix
 create mode 100644 pkgs/by-name/re/reptor/package.nix
 create mode 100644 pkgs/by-name/re/reuse/package.nix
 create mode 100644 pkgs/by-name/rn/rnginline/package.nix
 create mode 100644 pkgs/by-name/ro/ropgadget/package.nix
 create mode 100644 pkgs/by-name/rs/rst2pdf/package.nix
 create mode 100644 pkgs/by-name/rs/rstcheck/package.nix
 create mode 100644 pkgs/by-name/s3/s3-credentials/package.nix
 create mode 100644 pkgs/by-name/sa/safety-cli/package.nix
 create mode 100644 pkgs/by-name/sc/scalene/package.nix
 create mode 100644 pkgs/by-name/sc/scour/package.nix
 create mode 100644 pkgs/by-name/sd/sdkmanager/package.nix
 create mode 100644 pkgs/by-name/se/semgrep/package.nix
 create mode 100644 pkgs/by-name/se/seqdiag/package.nix
 create mode 100644 pkgs/by-name/se/sev-snp-measure/package.nix
 create mode 100644 pkgs/by-name/sh/shaperglot/package.nix
 create mode 100644 pkgs/by-name/sh/shiv/package.nix
 create mode 100644 pkgs/by-name/si/sieveshell/package.nix
 create mode 100644 pkgs/by-name/sl/slither-analyzer/package.nix
 create mode 100644 pkgs/by-name/sn/snscrape/package.nix
 create mode 100644 pkgs/by-name/so/socialscan/package.nix
 create mode 100644 pkgs/by-name/so/solc-select/package.nix
 create mode 100644 pkgs/by-name/sp/speedtest-cli/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx-autobuild/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx-serve/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx/package.nix
 create mode 100644 pkgs/by-name/sp/spyder/package.nix
 create mode 100644 pkgs/by-name/sq/sqlite-utils/package.nix
 create mode 100644 pkgs/by-name/sq/sqlmap/package.nix
 create mode 100644 pkgs/by-name/st/staticjinja/package.nix
 create mode 100644 pkgs/by-name/st/stm32loader/package.nix
 create mode 100644 pkgs/by-name/st/streamlit/package.nix
 create mode 100644 pkgs/by-name/su/subzerod/package.nix
 create mode 100644 pkgs/by-name/sv/svg2tikz/package.nix
 create mode 100644 pkgs/by-name/sw/swiftclient/package.nix
 create mode 100644 pkgs/by-name/ta/tabview/package.nix
 create mode 100644 pkgs/by-name/ta/taxi-cli/package.nix
 create mode 100644 pkgs/by-name/te/terminaltexteffects/package.nix
 create mode 100644 pkgs/by-name/tr/translatepy/package.nix
 create mode 100644 pkgs/by-name/tr/trezor-agent/package.nix
 create mode 100644 pkgs/by-name/tr/trezorctl/package.nix
 create mode 100644 pkgs/by-name/tr/troveclient/package.nix
 create mode 100644 pkgs/by-name/tr/trytond/package.nix
 create mode 100644 pkgs/by-name/tt/ttp/package.nix
 create mode 100644 pkgs/by-name/tw/twine/package.nix
 create mode 100644 pkgs/by-name/ue/ueberzug/package.nix
 create mode 100644 pkgs/by-name/uf/ufolint/package.nix
 create mode 100644 pkgs/by-name/un/unify/package.nix
 create mode 100644 pkgs/by-name/un/unrpa/package.nix
 create mode 100644 pkgs/by-name/up/update-dotdee/package.nix
 create mode 100644 pkgs/by-name/us/usort/package.nix
 create mode 100644 pkgs/by-name/vc/vcard/package.nix
 create mode 100644 pkgs/by-name/vd/vdirsyncer/package.nix
 create mode 100644 pkgs/by-name/vi/virtualenv-clone/package.nix
 create mode 100644 pkgs/by-name/vi/virtualenv/package.nix
 create mode 100644 pkgs/by-name/vl/vllm/package.nix
 create mode 100644 pkgs/by-name/vn/vncdo/package.nix
 create mode 100644 pkgs/by-name/vp/vprof/package.nix
 create mode 100644 pkgs/by-name/vy/vyper/package.nix
 create mode 100644 pkgs/by-name/wa/watcherclient/package.nix
 create mode 100644 pkgs/by-name/we/webssh/package.nix
 create mode 100644 pkgs/by-name/wf/wfuzz/package.nix
 create mode 100644 pkgs/by-name/wh/whispers/package.nix
 create mode 100644 pkgs/by-name/xd/xdot/package.nix
 create mode 100644 pkgs/by-name/xk/xkcdpass/package.nix
 create mode 100644 pkgs/by-name/xl/xlsx2csv/package.nix
 create mode 100644 pkgs/by-name/xm/xml2rfc/package.nix
 create mode 100644 pkgs/by-name/ya/yamale/package.nix
 create mode 100644 pkgs/by-name/ya/yamllint/package.nix
 create mode 100644 pkgs/by-name/ya/yapf/package.nix
 create mode 100644 pkgs/by-name/yd/ydiff/package.nix
 create mode 100644 pkgs/by-name/yo/youtube-dl-light/package.nix
 create mode 100644 pkgs/by-name/yo/youtube-dl/package.nix
 create mode 100644 pkgs/by-name/yq/yq/package.nix
 create mode 100644 pkgs/by-name/zu/zunclient/package.nix

diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
new file mode 100644
index 000000000000..f0f0e6e6b835
--- /dev/null
+++ b/pkgs/by-name/ac/acquire/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.acquire) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ac/actdiag/package.nix b/pkgs/by-name/ac/actdiag/package.nix
new file mode 100644
index 000000000000..20bb3ecd5f57
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.actdiag) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ai/aioblescan/package.nix b/pkgs/by-name/ai/aioblescan/package.nix
new file mode 100644
index 000000000000..c355a3543b55
--- /dev/null
+++ b/pkgs/by-name/ai/aioblescan/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.aioblescan) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/an/androguard/package.nix b/pkgs/by-name/an/androguard/package.nix
new file mode 100644
index 000000000000..5163efbb7afb
--- /dev/null
+++ b/pkgs/by-name/an/androguard/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.androguard) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/an/ansi2html/package.nix b/pkgs/by-name/an/ansi2html/package.nix
new file mode 100644
index 000000000000..cbe18c0d61bb
--- /dev/null
+++ b/pkgs/by-name/an/ansi2html/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ansi2html) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/an/ansible-builder/package.nix b/pkgs/by-name/an/ansible-builder/package.nix
new file mode 100644
index 000000000000..f2363f55bc47
--- /dev/null
+++ b/pkgs/by-name/an/ansible-builder/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ansible-builder) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/an/ansible_2_19/package.nix b/pkgs/by-name/an/ansible_2_19/package.nix
new file mode 100644
index 000000000000..3baecd269916
--- /dev/null
+++ b/pkgs/by-name/an/ansible_2_19/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ansible-core) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/an/anybadge/package.nix b/pkgs/by-name/an/anybadge/package.nix
new file mode 100644
index 000000000000..2cedf907f6fb
--- /dev/null
+++ b/pkgs/by-name/an/anybadge/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.anybadge) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ao/aocd/package.nix b/pkgs/by-name/ao/aocd/package.nix
new file mode 100644
index 000000000000..468c7277275c
--- /dev/null
+++ b/pkgs/by-name/ao/aocd/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.aocd) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ap/apprise/package.nix b/pkgs/by-name/ap/apprise/package.nix
new file mode 100644
index 000000000000..eff1f2769f59
--- /dev/null
+++ b/pkgs/by-name/ap/apprise/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.apprise) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ar/arelle/package.nix b/pkgs/by-name/ar/arelle/package.nix
new file mode 100644
index 000000000000..7e185252b6c9
--- /dev/null
+++ b/pkgs/by-name/ar/arelle/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.arelle) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ar/argparse-manpage/package.nix b/pkgs/by-name/ar/argparse-manpage/package.nix
new file mode 100644
index 000000000000..fc76d94af6fc
--- /dev/null
+++ b/pkgs/by-name/ar/argparse-manpage/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.argparse-manpage) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/au/auditwheel/package.nix b/pkgs/by-name/au/auditwheel/package.nix
new file mode 100644
index 000000000000..94b968f342aa
--- /dev/null
+++ b/pkgs/by-name/au/auditwheel/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.auditwheel) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/au/autoflake/package.nix b/pkgs/by-name/au/autoflake/package.nix
new file mode 100644
index 000000000000..e99512bdf49a
--- /dev/null
+++ b/pkgs/by-name/au/autoflake/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.autoflake) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/aw/aws-adfs/package.nix b/pkgs/by-name/aw/aws-adfs/package.nix
new file mode 100644
index 000000000000..1a61726c5b82
--- /dev/null
+++ b/pkgs/by-name/aw/aws-adfs/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.aws-adfs) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ba/bandit/package.nix b/pkgs/by-name/ba/bandit/package.nix
new file mode 100644
index 000000000000..8c3e1fdc09a7
--- /dev/null
+++ b/pkgs/by-name/ba/bandit/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.bandit) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ba/barbicanclient/package.nix b/pkgs/by-name/ba/barbicanclient/package.nix
new file mode 100644
index 000000000000..a6ce0b08822a
--- /dev/null
+++ b/pkgs/by-name/ba/barbicanclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-barbicanclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ba/basedmypy/package.nix b/pkgs/by-name/ba/basedmypy/package.nix
new file mode 100644
index 000000000000..0deb0e92b65c
--- /dev/null
+++ b/pkgs/by-name/ba/basedmypy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.basedmypy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beancount-black/package.nix b/pkgs/by-name/be/beancount-black/package.nix
new file mode 100644
index 000000000000..90cc6d4eda61
--- /dev/null
+++ b/pkgs/by-name/be/beancount-black/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beancount-black) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beancount/package.nix b/pkgs/by-name/be/beancount/package.nix
new file mode 100644
index 000000000000..e1e662d2e273
--- /dev/null
+++ b/pkgs/by-name/be/beancount/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beancount) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beancount_2/package.nix b/pkgs/by-name/be/beancount_2/package.nix
new file mode 100644
index 000000000000..ad8d3d19b454
--- /dev/null
+++ b/pkgs/by-name/be/beancount_2/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beancount_2) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beanhub-cli/package.nix b/pkgs/by-name/be/beanhub-cli/package.nix
new file mode 100644
index 000000000000..2034ed796307
--- /dev/null
+++ b/pkgs/by-name/be/beanhub-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beanhub-cli) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beanquery/package.nix b/pkgs/by-name/be/beanquery/package.nix
new file mode 100644
index 000000000000..d465de8c8129
--- /dev/null
+++ b/pkgs/by-name/be/beanquery/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beanquery) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/beautysh/package.nix b/pkgs/by-name/be/beautysh/package.nix
new file mode 100644
index 000000000000..480ce58f64be
--- /dev/null
+++ b/pkgs/by-name/be/beautysh/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.beautysh) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/be/behave/package.nix b/pkgs/by-name/be/behave/package.nix
new file mode 100644
index 000000000000..75badd0c454e
--- /dev/null
+++ b/pkgs/by-name/be/behave/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.behave) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bi/biliass/package.nix b/pkgs/by-name/bi/biliass/package.nix
new file mode 100644
index 000000000000..33d61d797050
--- /dev/null
+++ b/pkgs/by-name/bi/biliass/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.biliass) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/black-macchiato/package.nix b/pkgs/by-name/bl/black-macchiato/package.nix
new file mode 100644
index 000000000000..9604a581368f
--- /dev/null
+++ b/pkgs/by-name/bl/black-macchiato/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.black-macchiato) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/black/package.nix b/pkgs/by-name/bl/black/package.nix
new file mode 100644
index 000000000000..b5946bebeccf
--- /dev/null
+++ b/pkgs/by-name/bl/black/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.black) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/blacken-docs/package.nix b/pkgs/by-name/bl/blacken-docs/package.nix
new file mode 100644
index 000000000000..f10d7b956695
--- /dev/null
+++ b/pkgs/by-name/bl/blacken-docs/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.blacken-docs) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/blockdiag/package.nix b/pkgs/by-name/bl/blockdiag/package.nix
new file mode 100644
index 000000000000..fbaea81f2610
--- /dev/null
+++ b/pkgs/by-name/bl/blockdiag/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.blockdiag) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/blocksat-cli/package.nix b/pkgs/by-name/bl/blocksat-cli/package.nix
new file mode 100644
index 000000000000..db29bebb0776
--- /dev/null
+++ b/pkgs/by-name/bl/blocksat-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.blocksat-cli) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bl/bloodhound-py/package.nix b/pkgs/by-name/bl/bloodhound-py/package.nix
new file mode 100644
index 000000000000..ed8c9c670377
--- /dev/null
+++ b/pkgs/by-name/bl/bloodhound-py/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.bloodhound-py) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/br/breezy/package.nix b/pkgs/by-name/br/breezy/package.nix
new file mode 100644
index 000000000000..eb1103494ed0
--- /dev/null
+++ b/pkgs/by-name/br/breezy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.breezy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bu/buildcatrust/package.nix b/pkgs/by-name/bu/buildcatrust/package.nix
new file mode 100644
index 000000000000..456abaa896ef
--- /dev/null
+++ b/pkgs/by-name/bu/buildcatrust/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.buildcatrust) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bu/bump2version/package.nix b/pkgs/by-name/bu/bump2version/package.nix
new file mode 100644
index 000000000000..083981d138a0
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.bump2version) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/bu/bundlewrap/package.nix b/pkgs/by-name/bu/bundlewrap/package.nix
new file mode 100644
index 000000000000..40d6a7a8b26f
--- /dev/null
+++ b/pkgs/by-name/bu/bundlewrap/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.bundlewrap) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cd/cdxj-indexer/package.nix b/pkgs/by-name/cd/cdxj-indexer/package.nix
new file mode 100644
index 000000000000..036f79f1bff1
--- /dev/null
+++ b/pkgs/by-name/cd/cdxj-indexer/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cdxj-indexer) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ce/certipy/package.nix b/pkgs/by-name/ce/certipy/package.nix
new file mode 100644
index 000000000000..d77ac94c7eb4
--- /dev/null
+++ b/pkgs/by-name/ce/certipy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.certipy-ad) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cf/cffconvert/package.nix b/pkgs/by-name/cf/cffconvert/package.nix
new file mode 100644
index 000000000000..dbb0d70cf2a6
--- /dev/null
+++ b/pkgs/by-name/cf/cffconvert/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cffconvert) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ci/circus/package.nix b/pkgs/by-name/ci/circus/package.nix
new file mode 100644
index 000000000000..886267be877b
--- /dev/null
+++ b/pkgs/by-name/ci/circus/package.nix
@@ -0,0 +1,14 @@
+{ lib, python310Packages, ... }@args:
+
+let
+  inherit (python310Packages.circus) override;
+in
+python310Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python310Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cl/cleanit/package.nix b/pkgs/by-name/cl/cleanit/package.nix
new file mode 100644
index 000000000000..ad10171153c3
--- /dev/null
+++ b/pkgs/by-name/cl/cleanit/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cleanit) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cl/clevercsv/package.nix b/pkgs/by-name/cl/clevercsv/package.nix
new file mode 100644
index 000000000000..695dbc08ecb9
--- /dev/null
+++ b/pkgs/by-name/cl/clevercsv/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.clevercsv) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cl/clickgen/package.nix b/pkgs/by-name/cl/clickgen/package.nix
new file mode 100644
index 000000000000..69ed1542e86f
--- /dev/null
+++ b/pkgs/by-name/cl/clickgen/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.clickgen) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cl/clickhouse-cli/package.nix b/pkgs/by-name/cl/clickhouse-cli/package.nix
new file mode 100644
index 000000000000..746a83663813
--- /dev/null
+++ b/pkgs/by-name/cl/clickhouse-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.clickhouse-cli) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/co/coconut/package.nix b/pkgs/by-name/co/coconut/package.nix
new file mode 100644
index 000000000000..c14689f92d51
--- /dev/null
+++ b/pkgs/by-name/co/coconut/package.nix
@@ -0,0 +1,14 @@
+{ lib, python312Packages, ... }@args:
+
+let
+  inherit (python312Packages.coconut) override;
+in
+python312Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python312Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/co/coloredlogs/package.nix b/pkgs/by-name/co/coloredlogs/package.nix
new file mode 100644
index 000000000000..6dec026f4ee1
--- /dev/null
+++ b/pkgs/by-name/co/coloredlogs/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.coloredlogs) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/co/cookiecutter/package.nix b/pkgs/by-name/co/cookiecutter/package.nix
new file mode 100644
index 000000000000..8c8bf0a33076
--- /dev/null
+++ b/pkgs/by-name/co/cookiecutter/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cookiecutter) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/co/corsair/package.nix b/pkgs/by-name/co/corsair/package.nix
new file mode 100644
index 000000000000..0ceedbed43dd
--- /dev/null
+++ b/pkgs/by-name/co/corsair/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.corsair-scan) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/co/cot/package.nix b/pkgs/by-name/co/cot/package.nix
new file mode 100644
index 000000000000..38bd4061e081
--- /dev/null
+++ b/pkgs/by-name/co/cot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cr/credstash/package.nix b/pkgs/by-name/cr/credstash/package.nix
new file mode 100644
index 000000000000..364d2d4a1434
--- /dev/null
+++ b/pkgs/by-name/cr/credstash/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.credstash) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cr/crossplane/package.nix b/pkgs/by-name/cr/crossplane/package.nix
new file mode 100644
index 000000000000..9b0a9c4587c6
--- /dev/null
+++ b/pkgs/by-name/cr/crossplane/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.crossplane) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cs/css-html-js-minify/package.nix b/pkgs/by-name/cs/css-html-js-minify/package.nix
new file mode 100644
index 000000000000..b2c717b48e1d
--- /dev/null
+++ b/pkgs/by-name/cs/css-html-js-minify/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.css-html-js-minify) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cs/csv2md/package.nix b/pkgs/by-name/cs/csv2md/package.nix
new file mode 100644
index 000000000000..00238c8594b9
--- /dev/null
+++ b/pkgs/by-name/cs/csv2md/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.csv2md) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/cv/cve/package.nix b/pkgs/by-name/cv/cve/package.nix
new file mode 100644
index 000000000000..d6b25420c4cb
--- /dev/null
+++ b/pkgs/by-name/cv/cve/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.cvelib) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/da/dataclass-wizard/package.nix b/pkgs/by-name/da/dataclass-wizard/package.nix
new file mode 100644
index 000000000000..1b802fc8be83
--- /dev/null
+++ b/pkgs/by-name/da/dataclass-wizard/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dataclass-wizard) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/da/datalad-gooey/package.nix b/pkgs/by-name/da/datalad-gooey/package.nix
new file mode 100644
index 000000000000..c064260c16f4
--- /dev/null
+++ b/pkgs/by-name/da/datalad-gooey/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.datalad-gooey) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/da/datalad/package.nix b/pkgs/by-name/da/datalad/package.nix
new file mode 100644
index 000000000000..982d937de80d
--- /dev/null
+++ b/pkgs/by-name/da/datalad/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.datalad) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/da/datasette/package.nix b/pkgs/by-name/da/datasette/package.nix
new file mode 100644
index 000000000000..57ecdc37829f
--- /dev/null
+++ b/pkgs/by-name/da/datasette/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.datasette) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/db/dbt/package.nix b/pkgs/by-name/db/dbt/package.nix
new file mode 100644
index 000000000000..8a800a2da9b9
--- /dev/null
+++ b/pkgs/by-name/db/dbt/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dbt-core) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/de/deep-translator/package.nix b/pkgs/by-name/de/deep-translator/package.nix
new file mode 100644
index 000000000000..eef0dd25508d
--- /dev/null
+++ b/pkgs/by-name/de/deep-translator/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.deep-translator) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/de/deepdiff/package.nix b/pkgs/by-name/de/deepdiff/package.nix
new file mode 100644
index 000000000000..bc9ff8b5767f
--- /dev/null
+++ b/pkgs/by-name/de/deepdiff/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.deepdiff) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/de/dehinter/package.nix b/pkgs/by-name/de/dehinter/package.nix
new file mode 100644
index 000000000000..4296efe7a4b2
--- /dev/null
+++ b/pkgs/by-name/de/dehinter/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dehinter) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/de/detect-secrets/package.nix b/pkgs/by-name/de/detect-secrets/package.nix
new file mode 100644
index 000000000000..93b9b126db03
--- /dev/null
+++ b/pkgs/by-name/de/detect-secrets/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.detect-secrets) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/di/diceware/package.nix b/pkgs/by-name/di/diceware/package.nix
new file mode 100644
index 000000000000..fc540b9669de
--- /dev/null
+++ b/pkgs/by-name/di/diceware/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.diceware) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/di/dinghy/package.nix b/pkgs/by-name/di/dinghy/package.nix
new file mode 100644
index 000000000000..0c82212b2b25
--- /dev/null
+++ b/pkgs/by-name/di/dinghy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dinghy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/dk/dkimpy/package.nix b/pkgs/by-name/dk/dkimpy/package.nix
new file mode 100644
index 000000000000..ae52ac855d00
--- /dev/null
+++ b/pkgs/by-name/dk/dkimpy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dkimpy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/dn/dnf-plugins-core/package.nix b/pkgs/by-name/dn/dnf-plugins-core/package.nix
new file mode 100644
index 000000000000..1dffdb74c29a
--- /dev/null
+++ b/pkgs/by-name/dn/dnf-plugins-core/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dnf-plugins-core) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/do/docutils/package.nix b/pkgs/by-name/do/docutils/package.nix
new file mode 100644
index 000000000000..c6485603469b
--- /dev/null
+++ b/pkgs/by-name/do/docutils/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.docutils) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/do/dodgy/package.nix b/pkgs/by-name/do/dodgy/package.nix
new file mode 100644
index 000000000000..d1432f12c36a
--- /dev/null
+++ b/pkgs/by-name/do/dodgy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dodgy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/do/doit/package.nix b/pkgs/by-name/do/doit/package.nix
new file mode 100644
index 000000000000..2a1a857b5d42
--- /dev/null
+++ b/pkgs/by-name/do/doit/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.doit) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/do/dot2tex/package.nix b/pkgs/by-name/do/dot2tex/package.nix
new file mode 100644
index 000000000000..8541a6d94754
--- /dev/null
+++ b/pkgs/by-name/do/dot2tex/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dot2tex) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/du/duden/package.nix b/pkgs/by-name/du/duden/package.nix
new file mode 100644
index 000000000000..6a6ece5c0fe2
--- /dev/null
+++ b/pkgs/by-name/du/duden/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.duden) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ea/easyocr/package.nix b/pkgs/by-name/ea/easyocr/package.nix
new file mode 100644
index 000000000000..f26890535d0f
--- /dev/null
+++ b/pkgs/by-name/ea/easyocr/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.easyocr) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ex/executor/package.nix b/pkgs/by-name/ex/executor/package.nix
new file mode 100644
index 000000000000..c3764cc1f2c2
--- /dev/null
+++ b/pkgs/by-name/ex/executor/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.executor) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/fa/fabric/package.nix b/pkgs/by-name/fa/fabric/package.nix
new file mode 100644
index 000000000000..40718d3488f9
--- /dev/null
+++ b/pkgs/by-name/fa/fabric/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.fabric) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/fi/filecheck/package.nix b/pkgs/by-name/fi/filecheck/package.nix
new file mode 100644
index 000000000000..7402fa5bd129
--- /dev/null
+++ b/pkgs/by-name/fi/filecheck/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.filecheck) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/fo/font-v/package.nix b/pkgs/by-name/fo/font-v/package.nix
new file mode 100644
index 000000000000..6a7416f403a8
--- /dev/null
+++ b/pkgs/by-name/fo/font-v/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.font-v) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/fo/fontbakery/package.nix b/pkgs/by-name/fo/fontbakery/package.nix
new file mode 100644
index 000000000000..10274898587b
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.fontbakery) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/fo/foxdot/package.nix b/pkgs/by-name/fo/foxdot/package.nix
new file mode 100644
index 000000000000..ea137c1e6061
--- /dev/null
+++ b/pkgs/by-name/fo/foxdot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.foxdot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ga/gawd/package.nix b/pkgs/by-name/ga/gawd/package.nix
new file mode 100644
index 000000000000..9eff411eaeb4
--- /dev/null
+++ b/pkgs/by-name/ga/gawd/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gawd) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gd/gdown/package.nix b/pkgs/by-name/gd/gdown/package.nix
new file mode 100644
index 000000000000..0c827577172c
--- /dev/null
+++ b/pkgs/by-name/gd/gdown/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gdown) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gh/ghp-import/package.nix b/pkgs/by-name/gh/ghp-import/package.nix
new file mode 100644
index 000000000000..45fd5a5ca0a5
--- /dev/null
+++ b/pkgs/by-name/gh/ghp-import/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ghp-import) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gh/ghrepo-stats/package.nix b/pkgs/by-name/gh/ghrepo-stats/package.nix
new file mode 100644
index 000000000000..618a68db5083
--- /dev/null
+++ b/pkgs/by-name/gh/ghrepo-stats/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ghrepo-stats) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gi/gibberish-detector/package.nix b/pkgs/by-name/gi/gibberish-detector/package.nix
new file mode 100644
index 000000000000..0c4d927d1b6e
--- /dev/null
+++ b/pkgs/by-name/gi/gibberish-detector/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gibberish-detector) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gi/gistyc/package.nix b/pkgs/by-name/gi/gistyc/package.nix
new file mode 100644
index 000000000000..175929da35d0
--- /dev/null
+++ b/pkgs/by-name/gi/gistyc/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gistyc) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gi/git-filter-repo/package.nix b/pkgs/by-name/gi/git-filter-repo/package.nix
new file mode 100644
index 000000000000..b383aea98a88
--- /dev/null
+++ b/pkgs/by-name/gi/git-filter-repo/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.git-filter-repo) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gi/git-revise/package.nix b/pkgs/by-name/gi/git-revise/package.nix
new file mode 100644
index 000000000000..b5801d1a5f42
--- /dev/null
+++ b/pkgs/by-name/gi/git-revise/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.git-revise) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gi/github-to-sqlite/package.nix b/pkgs/by-name/gi/github-to-sqlite/package.nix
new file mode 100644
index 000000000000..2fb1e15f7a23
--- /dev/null
+++ b/pkgs/by-name/gi/github-to-sqlite/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.github-to-sqlite) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gl/glanceclient/package.nix b/pkgs/by-name/gl/glanceclient/package.nix
new file mode 100644
index 000000000000..fc3d0eb74b4e
--- /dev/null
+++ b/pkgs/by-name/gl/glanceclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-glanceclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/go/google-compute-engine/package.nix b/pkgs/by-name/go/google-compute-engine/package.nix
new file mode 100644
index 000000000000..dabdeabfb320
--- /dev/null
+++ b/pkgs/by-name/go/google-compute-engine/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.google-compute-engine) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gp/gprof2dot/package.nix b/pkgs/by-name/gp/gprof2dot/package.nix
new file mode 100644
index 000000000000..bfb03cb5b0b5
--- /dev/null
+++ b/pkgs/by-name/gp/gprof2dot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gprof2dot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gr/griffe/package.nix b/pkgs/by-name/gr/griffe/package.nix
new file mode 100644
index 000000000000..b2d25a566bb2
--- /dev/null
+++ b/pkgs/by-name/gr/griffe/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.griffe) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gr/gruut-ipa/package.nix b/pkgs/by-name/gr/gruut-ipa/package.nix
new file mode 100644
index 000000000000..52df069e70f4
--- /dev/null
+++ b/pkgs/by-name/gr/gruut-ipa/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gruut-ipa) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gr/gruut/package.nix b/pkgs/by-name/gr/gruut/package.nix
new file mode 100644
index 000000000000..6304cf2f7457
--- /dev/null
+++ b/pkgs/by-name/gr/gruut/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gruut) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/gv/gvm-tools/package.nix b/pkgs/by-name/gv/gvm-tools/package.nix
new file mode 100644
index 000000000000..8d0de0246ee3
--- /dev/null
+++ b/pkgs/by-name/gv/gvm-tools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.gvm-tools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ha/hachoir/package.nix b/pkgs/by-name/ha/hachoir/package.nix
new file mode 100644
index 000000000000..2c27b46ac0d1
--- /dev/null
+++ b/pkgs/by-name/ha/hachoir/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hachoir) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ha/hassil/package.nix b/pkgs/by-name/ha/hassil/package.nix
new file mode 100644
index 000000000000..dfcd1dbe38ef
--- /dev/null
+++ b/pkgs/by-name/ha/hassil/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hassil) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/he/heatclient/package.nix b/pkgs/by-name/he/heatclient/package.nix
new file mode 100644
index 000000000000..0f3b08f44a1b
--- /dev/null
+++ b/pkgs/by-name/he/heatclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-heatclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hj/hjson/package.nix b/pkgs/by-name/hj/hjson/package.nix
new file mode 100644
index 000000000000..d1913830aa02
--- /dev/null
+++ b/pkgs/by-name/hj/hjson/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hjson) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hl/hledger-utils/package.nix b/pkgs/by-name/hl/hledger-utils/package.nix
new file mode 100644
index 000000000000..18641ecd4abb
--- /dev/null
+++ b/pkgs/by-name/hl/hledger-utils/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hledger-utils) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ho/hocr-tools/package.nix b/pkgs/by-name/ho/hocr-tools/package.nix
new file mode 100644
index 000000000000..5ec24f7ff84b
--- /dev/null
+++ b/pkgs/by-name/ho/hocr-tools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hocr-tools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hp/hpccm/package.nix b/pkgs/by-name/hp/hpccm/package.nix
new file mode 100644
index 000000000000..9e6cb7cb9254
--- /dev/null
+++ b/pkgs/by-name/hp/hpccm/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hpccm) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ht/httpie/package.nix b/pkgs/by-name/ht/httpie/package.nix
new file mode 100644
index 000000000000..0eb5724bc94e
--- /dev/null
+++ b/pkgs/by-name/ht/httpie/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.httpie) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hu/humanfriendly/package.nix b/pkgs/by-name/hu/humanfriendly/package.nix
new file mode 100644
index 000000000000..35017280e76e
--- /dev/null
+++ b/pkgs/by-name/hu/humanfriendly/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.humanfriendly) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hw/hwi/package.nix b/pkgs/by-name/hw/hwi/package.nix
new file mode 100644
index 000000000000..9992c40b8880
--- /dev/null
+++ b/pkgs/by-name/hw/hwi/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hwi) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hy/hy/package.nix b/pkgs/by-name/hy/hy/package.nix
new file mode 100644
index 000000000000..c4f3c8004094
--- /dev/null
+++ b/pkgs/by-name/hy/hy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/hy/hyperglot/package.nix b/pkgs/by-name/hy/hyperglot/package.nix
new file mode 100644
index 000000000000..1669dd406e8b
--- /dev/null
+++ b/pkgs/by-name/hy/hyperglot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.hyperglot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/i-/i-pi/package.nix b/pkgs/by-name/i-/i-pi/package.nix
new file mode 100644
index 000000000000..0deeb83af5ec
--- /dev/null
+++ b/pkgs/by-name/i-/i-pi/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.i-pi) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/id/idasen/package.nix b/pkgs/by-name/id/idasen/package.nix
new file mode 100644
index 000000000000..b6c7ac515875
--- /dev/null
+++ b/pkgs/by-name/id/idasen/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.idasen) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/im/img2pdf/package.nix b/pkgs/by-name/im/img2pdf/package.nix
new file mode 100644
index 000000000000..c11bd7392f1d
--- /dev/null
+++ b/pkgs/by-name/im/img2pdf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.img2pdf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/in/indexed-bzip2/package.nix b/pkgs/by-name/in/indexed-bzip2/package.nix
new file mode 100644
index 000000000000..4a17aa011400
--- /dev/null
+++ b/pkgs/by-name/in/indexed-bzip2/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.indexed-bzip2) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/in/intensity-normalization/package.nix b/pkgs/by-name/in/intensity-normalization/package.nix
new file mode 100644
index 000000000000..bb30e44a4a53
--- /dev/null
+++ b/pkgs/by-name/in/intensity-normalization/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.intensity-normalization) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/in/internetarchive/package.nix b/pkgs/by-name/in/internetarchive/package.nix
new file mode 100644
index 000000000000..1d1e673e7309
--- /dev/null
+++ b/pkgs/by-name/in/internetarchive/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.internetarchive) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/io/iocextract/package.nix b/pkgs/by-name/io/iocextract/package.nix
new file mode 100644
index 000000000000..0116ff5555ec
--- /dev/null
+++ b/pkgs/by-name/io/iocextract/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.iocextract) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/io/iocsearcher/package.nix b/pkgs/by-name/io/iocsearcher/package.nix
new file mode 100644
index 000000000000..d15d23339ef0
--- /dev/null
+++ b/pkgs/by-name/io/iocsearcher/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.iocsearcher) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ir/ironicclient/package.nix b/pkgs/by-name/ir/ironicclient/package.nix
new file mode 100644
index 000000000000..6ab065148969
--- /dev/null
+++ b/pkgs/by-name/ir/ironicclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-ironicclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/j2/j2cli/package.nix b/pkgs/by-name/j2/j2cli/package.nix
new file mode 100644
index 000000000000..39940c3e2902
--- /dev/null
+++ b/pkgs/by-name/j2/j2cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python311Packages, ... }@args:
+
+let
+  inherit (python311Packages.j2cli) override;
+in
+python311Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python311Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/j2/j2lint/package.nix b/pkgs/by-name/j2/j2lint/package.nix
new file mode 100644
index 000000000000..7fbc099bdaa3
--- /dev/null
+++ b/pkgs/by-name/j2/j2lint/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.j2lint) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/jc/jc/package.nix b/pkgs/by-name/jc/jc/package.nix
new file mode 100644
index 000000000000..a4833a745b73
--- /dev/null
+++ b/pkgs/by-name/jc/jc/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.jc) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/je/jello/package.nix b/pkgs/by-name/je/jello/package.nix
new file mode 100644
index 000000000000..62f991c87d88
--- /dev/null
+++ b/pkgs/by-name/je/jello/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.jello) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/je/jenkins-job-builder/package.nix b/pkgs/by-name/je/jenkins-job-builder/package.nix
new file mode 100644
index 000000000000..2f40a3ec3a97
--- /dev/null
+++ b/pkgs/by-name/je/jenkins-job-builder/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.jenkins-job-builder) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/jp/jpylyzer/package.nix b/pkgs/by-name/jp/jpylyzer/package.nix
new file mode 100644
index 000000000000..0c19f8e5f871
--- /dev/null
+++ b/pkgs/by-name/jp/jpylyzer/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.jpylyzer) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/js/jsbeautifier/package.nix b/pkgs/by-name/js/jsbeautifier/package.nix
new file mode 100644
index 000000000000..08b712b74dc7
--- /dev/null
+++ b/pkgs/by-name/js/jsbeautifier/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.jsbeautifier) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/js/json-schema-for-humans/package.nix b/pkgs/by-name/js/json-schema-for-humans/package.nix
new file mode 100644
index 000000000000..048fcdaccb17
--- /dev/null
+++ b/pkgs/by-name/js/json-schema-for-humans/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.json-schema-for-humans) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ka/kaggle/package.nix b/pkgs/by-name/ka/kaggle/package.nix
new file mode 100644
index 000000000000..26bc3ace72e4
--- /dev/null
+++ b/pkgs/by-name/ka/kaggle/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.kaggle) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ke/keepkey-agent/package.nix b/pkgs/by-name/ke/keepkey-agent/package.nix
new file mode 100644
index 000000000000..58e24c4743a7
--- /dev/null
+++ b/pkgs/by-name/ke/keepkey-agent/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.keepkey-agent) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/kl/klaus/package.nix b/pkgs/by-name/kl/klaus/package.nix
new file mode 100644
index 000000000000..2b635e1df399
--- /dev/null
+++ b/pkgs/by-name/kl/klaus/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.klaus) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/la/latex2mathml/package.nix b/pkgs/by-name/la/latex2mathml/package.nix
new file mode 100644
index 000000000000..c7d53ac9e81a
--- /dev/null
+++ b/pkgs/by-name/la/latex2mathml/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.latex2mathml) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ld/ldapdomaindump/package.nix b/pkgs/by-name/ld/ldapdomaindump/package.nix
new file mode 100644
index 000000000000..8010ecd03692
--- /dev/null
+++ b/pkgs/by-name/ld/ldapdomaindump/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ldapdomaindump) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/le/leanblueprint/package.nix b/pkgs/by-name/le/leanblueprint/package.nix
new file mode 100644
index 000000000000..bfcf115931a3
--- /dev/null
+++ b/pkgs/by-name/le/leanblueprint/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.leanblueprint) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/le/ledger-agent/package.nix b/pkgs/by-name/le/ledger-agent/package.nix
new file mode 100644
index 000000000000..7747d18c3829
--- /dev/null
+++ b/pkgs/by-name/le/ledger-agent/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ledger-agent) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/le/lexicon/package.nix b/pkgs/by-name/le/lexicon/package.nix
new file mode 100644
index 000000000000..45487367dd21
--- /dev/null
+++ b/pkgs/by-name/le/lexicon/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dns-lexicon) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/li/libfx2/package.nix b/pkgs/by-name/li/libfx2/package.nix
new file mode 100644
index 000000000000..545e97215367
--- /dev/null
+++ b/pkgs/by-name/li/libfx2/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.fx2) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/li/libretranslate/package.nix b/pkgs/by-name/li/libretranslate/package.nix
new file mode 100644
index 000000000000..16a41f598d7b
--- /dev/null
+++ b/pkgs/by-name/li/libretranslate/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.libretranslate) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/li/liquidctl/package.nix b/pkgs/by-name/li/liquidctl/package.nix
new file mode 100644
index 000000000000..34f39a2d0944
--- /dev/null
+++ b/pkgs/by-name/li/liquidctl/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.liquidctl) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/li/lit/package.nix b/pkgs/by-name/li/lit/package.nix
new file mode 100644
index 000000000000..3122c6664d3c
--- /dev/null
+++ b/pkgs/by-name/li/lit/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.lit) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/lu/luddite/package.nix b/pkgs/by-name/lu/luddite/package.nix
new file mode 100644
index 000000000000..afedf701e256
--- /dev/null
+++ b/pkgs/by-name/lu/luddite/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.luddite) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/m2/m2r/package.nix b/pkgs/by-name/m2/m2r/package.nix
new file mode 100644
index 000000000000..263d3e402ee2
--- /dev/null
+++ b/pkgs/by-name/m2/m2r/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.m2r) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/maestral/package.nix b/pkgs/by-name/ma/maestral/package.nix
new file mode 100644
index 000000000000..c631db8f2b07
--- /dev/null
+++ b/pkgs/by-name/ma/maestral/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.maestral) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/magic-wormhole/package.nix b/pkgs/by-name/ma/magic-wormhole/package.nix
new file mode 100644
index 000000000000..a63a09c611f3
--- /dev/null
+++ b/pkgs/by-name/ma/magic-wormhole/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.magic-wormhole) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/magika/package.nix b/pkgs/by-name/ma/magika/package.nix
new file mode 100644
index 000000000000..b9d80f370bf1
--- /dev/null
+++ b/pkgs/by-name/ma/magika/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.magika) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/magnumclient/package.nix b/pkgs/by-name/ma/magnumclient/package.nix
new file mode 100644
index 000000000000..e5f7c9ceabff
--- /dev/null
+++ b/pkgs/by-name/ma/magnumclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-magnumclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/manilaclient/package.nix b/pkgs/by-name/ma/manilaclient/package.nix
new file mode 100644
index 000000000000..7ea3efe15143
--- /dev/null
+++ b/pkgs/by-name/ma/manilaclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-manilaclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/marimo/package.nix b/pkgs/by-name/ma/marimo/package.nix
new file mode 100644
index 000000000000..5e0b5ad358f2
--- /dev/null
+++ b/pkgs/by-name/ma/marimo/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.marimo) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
new file mode 100644
index 000000000000..bfb034786197
--- /dev/null
+++ b/pkgs/by-name/ma/materialx/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.materialx) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ma/maubot/package.nix b/pkgs/by-name/ma/maubot/package.nix
new file mode 100644
index 000000000000..be6e9d74526f
--- /dev/null
+++ b/pkgs/by-name/ma/maubot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.maubot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mc/mcstatus/package.nix b/pkgs/by-name/mc/mcstatus/package.nix
new file mode 100644
index 000000000000..221b72d8425b
--- /dev/null
+++ b/pkgs/by-name/mc/mcstatus/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mcstatus) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/md/md2gemini/package.nix b/pkgs/by-name/md/md2gemini/package.nix
new file mode 100644
index 000000000000..bd4a4b8b9be5
--- /dev/null
+++ b/pkgs/by-name/md/md2gemini/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.md2gemini) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/md/md2pdf/package.nix b/pkgs/by-name/md/md2pdf/package.nix
new file mode 100644
index 000000000000..1f5b2ee91463
--- /dev/null
+++ b/pkgs/by-name/md/md2pdf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.md2pdf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mi/minari/package.nix b/pkgs/by-name/mi/minari/package.nix
new file mode 100644
index 000000000000..aab2a59df855
--- /dev/null
+++ b/pkgs/by-name/mi/minari/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.minari) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mi/mistralclient/package.nix b/pkgs/by-name/mi/mistralclient/package.nix
new file mode 100644
index 000000000000..993597017bf6
--- /dev/null
+++ b/pkgs/by-name/mi/mistralclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-mistralclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
new file mode 100644
index 000000000000..82051ae2459b
--- /dev/null
+++ b/pkgs/by-name/mi/mitmproxy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mitmproxy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mk/mkdocs/package.nix b/pkgs/by-name/mk/mkdocs/package.nix
new file mode 100644
index 000000000000..3f20ffb1513f
--- /dev/null
+++ b/pkgs/by-name/mk/mkdocs/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mkdocs) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mo/molbar/package.nix b/pkgs/by-name/mo/molbar/package.nix
new file mode 100644
index 000000000000..9e8172e9ea87
--- /dev/null
+++ b/pkgs/by-name/mo/molbar/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.molbar) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mo/molecule/package.nix b/pkgs/by-name/mo/molecule/package.nix
new file mode 100644
index 000000000000..4624ffe1a860
--- /dev/null
+++ b/pkgs/by-name/mo/molecule/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.molecule) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ms/msoffcrypto-tool/package.nix b/pkgs/by-name/ms/msoffcrypto-tool/package.nix
new file mode 100644
index 000000000000..3e0e1ea21027
--- /dev/null
+++ b/pkgs/by-name/ms/msoffcrypto-tool/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.msoffcrypto-tool) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/mu/mullvad-closest/package.nix b/pkgs/by-name/mu/mullvad-closest/package.nix
new file mode 100644
index 000000000000..d8f72020458b
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad-closest/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mullvad-closest) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/my/myfitnesspal/package.nix b/pkgs/by-name/my/myfitnesspal/package.nix
new file mode 100644
index 000000000000..f35f2fbab253
--- /dev/null
+++ b/pkgs/by-name/my/myfitnesspal/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.myfitnesspal) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/my/mygpoclient/package.nix b/pkgs/by-name/my/mygpoclient/package.nix
new file mode 100644
index 000000000000..d58f37996e0c
--- /dev/null
+++ b/pkgs/by-name/my/mygpoclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mygpoclient) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/my/mypy-protobuf/package.nix b/pkgs/by-name/my/mypy-protobuf/package.nix
new file mode 100644
index 000000000000..aaf12efd7eb9
--- /dev/null
+++ b/pkgs/by-name/my/mypy-protobuf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mypy-protobuf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/my/mypy/package.nix b/pkgs/by-name/my/mypy/package.nix
new file mode 100644
index 000000000000..90b08350e810
--- /dev/null
+++ b/pkgs/by-name/my/mypy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.mypy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/na/nanoemoji/package.nix b/pkgs/by-name/na/nanoemoji/package.nix
new file mode 100644
index 000000000000..3390aa59bc97
--- /dev/null
+++ b/pkgs/by-name/na/nanoemoji/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nanoemoji) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/na/napari/package.nix b/pkgs/by-name/na/napari/package.nix
new file mode 100644
index 000000000000..365adf5e4d69
--- /dev/null
+++ b/pkgs/by-name/na/napari/package.nix
@@ -0,0 +1,14 @@
+{ lib, python312Packages, ... }@args:
+
+let
+  inherit (python312Packages.napari) override;
+in
+python312Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python312Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ne/neutronclient/package.nix b/pkgs/by-name/ne/neutronclient/package.nix
new file mode 100644
index 000000000000..38cab6967c19
--- /dev/null
+++ b/pkgs/by-name/ne/neutronclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-neutronclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ni/nix-prefetch-github/package.nix b/pkgs/by-name/ni/nix-prefetch-github/package.nix
new file mode 100644
index 000000000000..68aa27ac4429
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-github/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nix-prefetch-github) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ni/nixpkgs-pytools/package.nix b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
new file mode 100644
index 000000000000..211d90663c9c
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nixpkgs-pytools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/no/nodepy-runtime/package.nix b/pkgs/by-name/no/nodepy-runtime/package.nix
new file mode 100644
index 000000000000..29dfde95280c
--- /dev/null
+++ b/pkgs/by-name/no/nodepy-runtime/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nodepy-runtime) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/no/notus-scanner/package.nix b/pkgs/by-name/no/notus-scanner/package.nix
new file mode 100644
index 000000000000..ce17cc71d861
--- /dev/null
+++ b/pkgs/by-name/no/notus-scanner/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.notus-scanner) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ns/nsz/package.nix b/pkgs/by-name/ns/nsz/package.nix
new file mode 100644
index 000000000000..479894f08b4c
--- /dev/null
+++ b/pkgs/by-name/ns/nsz/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nsz) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/nt/nth/package.nix b/pkgs/by-name/nt/nth/package.nix
new file mode 100644
index 000000000000..4b7d2c4a73ad
--- /dev/null
+++ b/pkgs/by-name/nt/nth/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.name-that-hash) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/nw/nwdiag/package.nix b/pkgs/by-name/nw/nwdiag/package.nix
new file mode 100644
index 000000000000..a5a706bb6ae3
--- /dev/null
+++ b/pkgs/by-name/nw/nwdiag/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.nwdiag) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/oc/ocrmypdf/package.nix b/pkgs/by-name/oc/ocrmypdf/package.nix
new file mode 100644
index 000000000000..8f1628385470
--- /dev/null
+++ b/pkgs/by-name/oc/ocrmypdf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ocrmypdf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ol/oletools/package.nix b/pkgs/by-name/ol/oletools/package.nix
new file mode 100644
index 000000000000..684248b379ec
--- /dev/null
+++ b/pkgs/by-name/ol/oletools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.oletools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/om/ome_zarr/package.nix b/pkgs/by-name/om/ome_zarr/package.nix
new file mode 100644
index 000000000000..7633710818e8
--- /dev/null
+++ b/pkgs/by-name/om/ome_zarr/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ome-zarr) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/on/online-judge-tools/package.nix b/pkgs/by-name/on/online-judge-tools/package.nix
new file mode 100644
index 000000000000..5b485d2f2449
--- /dev/null
+++ b/pkgs/by-name/on/online-judge-tools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.online-judge-tools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/op/open-interpreter/package.nix b/pkgs/by-name/op/open-interpreter/package.nix
new file mode 100644
index 000000000000..9c636a446eea
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.open-interpreter) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/op/openai-whisper/package.nix b/pkgs/by-name/op/openai-whisper/package.nix
new file mode 100644
index 000000000000..45671f0271da
--- /dev/null
+++ b/pkgs/by-name/op/openai-whisper/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.openai-whisper) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/op/openai/package.nix b/pkgs/by-name/op/openai/package.nix
new file mode 100644
index 000000000000..309759936848
--- /dev/null
+++ b/pkgs/by-name/op/openai/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.openai) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/op/openrazer-daemon/package.nix b/pkgs/by-name/op/openrazer-daemon/package.nix
new file mode 100644
index 000000000000..8a754a507ec4
--- /dev/null
+++ b/pkgs/by-name/op/openrazer-daemon/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.openrazer-daemon) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/op/openstackclient/package.nix b/pkgs/by-name/op/openstackclient/package.nix
new file mode 100644
index 000000000000..1a7493e170f5
--- /dev/null
+++ b/pkgs/by-name/op/openstackclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-openstackclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pa/papis/package.nix b/pkgs/by-name/pa/papis/package.nix
new file mode 100644
index 000000000000..a021d56fa407
--- /dev/null
+++ b/pkgs/by-name/pa/papis/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.papis) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pa/patool/package.nix b/pkgs/by-name/pa/patool/package.nix
new file mode 100644
index 000000000000..3fb67e789717
--- /dev/null
+++ b/pkgs/by-name/pa/patool/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.patool) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pd/pdb2pqr/package.nix b/pkgs/by-name/pd/pdb2pqr/package.nix
new file mode 100644
index 000000000000..571f2b544f40
--- /dev/null
+++ b/pkgs/by-name/pd/pdb2pqr/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pdb2pqr) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pd/pdfminer/package.nix b/pkgs/by-name/pd/pdfminer/package.nix
new file mode 100644
index 000000000000..a9af675e1951
--- /dev/null
+++ b/pkgs/by-name/pd/pdfminer/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pdfminer-six) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pg/pgcli/package.nix b/pkgs/by-name/pg/pgcli/package.nix
new file mode 100644
index 000000000000..4a5bc384fa88
--- /dev/null
+++ b/pkgs/by-name/pg/pgcli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pgcli) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ph/philipstv/package.nix b/pkgs/by-name/ph/philipstv/package.nix
new file mode 100644
index 000000000000..a1daddcf1074
--- /dev/null
+++ b/pkgs/by-name/ph/philipstv/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.philipstv) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pi/pijuice/package.nix b/pkgs/by-name/pi/pijuice/package.nix
new file mode 100644
index 000000000000..f997c933e869
--- /dev/null
+++ b/pkgs/by-name/pi/pijuice/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pijuice) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pi/pinboard/package.nix b/pkgs/by-name/pi/pinboard/package.nix
new file mode 100644
index 000000000000..1249155671cd
--- /dev/null
+++ b/pkgs/by-name/pi/pinboard/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pinboard) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pi/pipx/package.nix b/pkgs/by-name/pi/pipx/package.nix
new file mode 100644
index 000000000000..e0d767f9aaa9
--- /dev/null
+++ b/pkgs/by-name/pi/pipx/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pipx) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pi/pixcat/package.nix b/pkgs/by-name/pi/pixcat/package.nix
new file mode 100644
index 000000000000..eec845da350c
--- /dev/null
+++ b/pkgs/by-name/pi/pixcat/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pixcat) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pn/pnglatex/package.nix b/pkgs/by-name/pn/pnglatex/package.nix
new file mode 100644
index 000000000000..5a6ce5ddc7db
--- /dev/null
+++ b/pkgs/by-name/pn/pnglatex/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pnglatex) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/po/powerline/package.nix b/pkgs/by-name/po/powerline/package.nix
new file mode 100644
index 000000000000..a80454020cd0
--- /dev/null
+++ b/pkgs/by-name/po/powerline/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.powerline) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pr/protonup-ng/package.nix b/pkgs/by-name/pr/protonup-ng/package.nix
new file mode 100644
index 000000000000..7028b6f029bb
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-ng/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.protonup-ng) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/pw/pwntools/package.nix b/pkgs/by-name/pw/pwntools/package.nix
new file mode 100644
index 000000000000..df370775adba
--- /dev/null
+++ b/pkgs/by-name/pw/pwntools/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pwntools) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/py-wacz/package.nix b/pkgs/by-name/py/py-wacz/package.nix
new file mode 100644
index 000000000000..a50f3889bfc3
--- /dev/null
+++ b/pkgs/by-name/py/py-wacz/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.wacz) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/py65/package.nix b/pkgs/by-name/py/py65/package.nix
new file mode 100644
index 000000000000..f8662d0259f3
--- /dev/null
+++ b/pkgs/by-name/py/py65/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.py65) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/py7zr/package.nix b/pkgs/by-name/py/py7zr/package.nix
new file mode 100644
index 000000000000..110d926a9e99
--- /dev/null
+++ b/pkgs/by-name/py/py7zr/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.py7zr) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pycflow2dot/package.nix b/pkgs/by-name/py/pycflow2dot/package.nix
new file mode 100644
index 000000000000..4db0cec6cb3e
--- /dev/null
+++ b/pkgs/by-name/py/pycflow2dot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pycflow2dot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pycobertura/package.nix b/pkgs/by-name/py/pycobertura/package.nix
new file mode 100644
index 000000000000..e54b03834292
--- /dev/null
+++ b/pkgs/by-name/py/pycobertura/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pycobertura) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pycoin/package.nix b/pkgs/by-name/py/pycoin/package.nix
new file mode 100644
index 000000000000..031c5e22091f
--- /dev/null
+++ b/pkgs/by-name/py/pycoin/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pycoin) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pycritty/package.nix b/pkgs/by-name/py/pycritty/package.nix
new file mode 100644
index 000000000000..b0f6e565a987
--- /dev/null
+++ b/pkgs/by-name/py/pycritty/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pycritty) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pydeps/package.nix b/pkgs/by-name/py/pydeps/package.nix
new file mode 100644
index 000000000000..ba366d719584
--- /dev/null
+++ b/pkgs/by-name/py/pydeps/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pydeps) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pyinfra/package.nix b/pkgs/by-name/py/pyinfra/package.nix
new file mode 100644
index 000000000000..b328544ee4b1
--- /dev/null
+++ b/pkgs/by-name/py/pyinfra/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pyinfra) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pylint/package.nix b/pkgs/by-name/py/pylint/package.nix
new file mode 100644
index 000000000000..e9f0228ac047
--- /dev/null
+++ b/pkgs/by-name/py/pylint/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pylint) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pyocd/package.nix b/pkgs/by-name/py/pyocd/package.nix
new file mode 100644
index 000000000000..9d892df8f71f
--- /dev/null
+++ b/pkgs/by-name/py/pyocd/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pyocd) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pypass/package.nix b/pkgs/by-name/py/pypass/package.nix
new file mode 100644
index 000000000000..846e7e8647bb
--- /dev/null
+++ b/pkgs/by-name/py/pypass/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pypass) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pypiserver/package.nix b/pkgs/by-name/py/pypiserver/package.nix
new file mode 100644
index 000000000000..05226a25659b
--- /dev/null
+++ b/pkgs/by-name/py/pypiserver/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pypiserver) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pyprof2calltree/package.nix b/pkgs/by-name/py/pyprof2calltree/package.nix
new file mode 100644
index 000000000000..d5f86d701c86
--- /dev/null
+++ b/pkgs/by-name/py/pyprof2calltree/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pyprof2calltree) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pyupgrade/package.nix b/pkgs/by-name/py/pyupgrade/package.nix
new file mode 100644
index 000000000000..bf6959e14c05
--- /dev/null
+++ b/pkgs/by-name/py/pyupgrade/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pyupgrade) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/py/pywal/package.nix b/pkgs/by-name/py/pywal/package.nix
new file mode 100644
index 000000000000..8be0f8db7948
--- /dev/null
+++ b/pkgs/by-name/py/pywal/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.pywal) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ra/rainbowstream/package.nix b/pkgs/by-name/ra/rainbowstream/package.nix
new file mode 100644
index 000000000000..2f8b3cb84563
--- /dev/null
+++ b/pkgs/by-name/ra/rainbowstream/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.rainbowstream) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ra/rapidgzip/package.nix b/pkgs/by-name/ra/rapidgzip/package.nix
new file mode 100644
index 000000000000..315b96fdbcfd
--- /dev/null
+++ b/pkgs/by-name/ra/rapidgzip/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.rapidgzip) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ra/ratarmount/package.nix b/pkgs/by-name/ra/ratarmount/package.nix
new file mode 100644
index 000000000000..fc21c45739f3
--- /dev/null
+++ b/pkgs/by-name/ra/ratarmount/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ratarmount) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/re/readmdict/package.nix b/pkgs/by-name/re/readmdict/package.nix
new file mode 100644
index 000000000000..7e75559523fc
--- /dev/null
+++ b/pkgs/by-name/re/readmdict/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.readmdict) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/re/remarshal/package.nix b/pkgs/by-name/re/remarshal/package.nix
new file mode 100644
index 000000000000..8a28ee57e2eb
--- /dev/null
+++ b/pkgs/by-name/re/remarshal/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.remarshal) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/re/reno/package.nix b/pkgs/by-name/re/reno/package.nix
new file mode 100644
index 000000000000..7624c2229653
--- /dev/null
+++ b/pkgs/by-name/re/reno/package.nix
@@ -0,0 +1,14 @@
+{ lib, python312Packages, ... }@args:
+
+let
+  inherit (python312Packages.reno) override;
+in
+python312Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python312Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/re/reptor/package.nix b/pkgs/by-name/re/reptor/package.nix
new file mode 100644
index 000000000000..b0671e765ff7
--- /dev/null
+++ b/pkgs/by-name/re/reptor/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.reptor) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/re/reuse/package.nix b/pkgs/by-name/re/reuse/package.nix
new file mode 100644
index 000000000000..93dcbd8d6527
--- /dev/null
+++ b/pkgs/by-name/re/reuse/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.reuse) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/rn/rnginline/package.nix b/pkgs/by-name/rn/rnginline/package.nix
new file mode 100644
index 000000000000..3ff6ea7ceffb
--- /dev/null
+++ b/pkgs/by-name/rn/rnginline/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.rnginline) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ro/ropgadget/package.nix b/pkgs/by-name/ro/ropgadget/package.nix
new file mode 100644
index 000000000000..1e44b4a44113
--- /dev/null
+++ b/pkgs/by-name/ro/ropgadget/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ropgadget) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/rs/rst2pdf/package.nix b/pkgs/by-name/rs/rst2pdf/package.nix
new file mode 100644
index 000000000000..23baf2c18b18
--- /dev/null
+++ b/pkgs/by-name/rs/rst2pdf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.rst2pdf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/rs/rstcheck/package.nix b/pkgs/by-name/rs/rstcheck/package.nix
new file mode 100644
index 000000000000..9f3c97976570
--- /dev/null
+++ b/pkgs/by-name/rs/rstcheck/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.rstcheck) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/s3/s3-credentials/package.nix b/pkgs/by-name/s3/s3-credentials/package.nix
new file mode 100644
index 000000000000..c9897736559a
--- /dev/null
+++ b/pkgs/by-name/s3/s3-credentials/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.s3-credentials) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sa/safety-cli/package.nix b/pkgs/by-name/sa/safety-cli/package.nix
new file mode 100644
index 000000000000..a5f74bf27449
--- /dev/null
+++ b/pkgs/by-name/sa/safety-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.safety) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sc/scalene/package.nix b/pkgs/by-name/sc/scalene/package.nix
new file mode 100644
index 000000000000..17cd33a9bc0d
--- /dev/null
+++ b/pkgs/by-name/sc/scalene/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.scalene) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sc/scour/package.nix b/pkgs/by-name/sc/scour/package.nix
new file mode 100644
index 000000000000..01b58c25bd54
--- /dev/null
+++ b/pkgs/by-name/sc/scour/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.scour) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sd/sdkmanager/package.nix b/pkgs/by-name/sd/sdkmanager/package.nix
new file mode 100644
index 000000000000..fade94478a10
--- /dev/null
+++ b/pkgs/by-name/sd/sdkmanager/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sdkmanager) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/se/semgrep/package.nix b/pkgs/by-name/se/semgrep/package.nix
new file mode 100644
index 000000000000..35dcdbdc412e
--- /dev/null
+++ b/pkgs/by-name/se/semgrep/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.semgrep) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/se/seqdiag/package.nix b/pkgs/by-name/se/seqdiag/package.nix
new file mode 100644
index 000000000000..1c3f48134108
--- /dev/null
+++ b/pkgs/by-name/se/seqdiag/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.seqdiag) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/se/sev-snp-measure/package.nix b/pkgs/by-name/se/sev-snp-measure/package.nix
new file mode 100644
index 000000000000..440229a2da7a
--- /dev/null
+++ b/pkgs/by-name/se/sev-snp-measure/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sev-snp-measure) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sh/shaperglot/package.nix b/pkgs/by-name/sh/shaperglot/package.nix
new file mode 100644
index 000000000000..51f1e8ded433
--- /dev/null
+++ b/pkgs/by-name/sh/shaperglot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.shaperglot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sh/shiv/package.nix b/pkgs/by-name/sh/shiv/package.nix
new file mode 100644
index 000000000000..4d406ddfccda
--- /dev/null
+++ b/pkgs/by-name/sh/shiv/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.shiv) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/si/sieveshell/package.nix b/pkgs/by-name/si/sieveshell/package.nix
new file mode 100644
index 000000000000..e3034bb45d04
--- /dev/null
+++ b/pkgs/by-name/si/sieveshell/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.managesieve) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
new file mode 100644
index 000000000000..10a380326c6f
--- /dev/null
+++ b/pkgs/by-name/sl/slither-analyzer/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.slither-analyzer) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sn/snscrape/package.nix b/pkgs/by-name/sn/snscrape/package.nix
new file mode 100644
index 000000000000..eee88cab0ab2
--- /dev/null
+++ b/pkgs/by-name/sn/snscrape/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.snscrape) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/so/socialscan/package.nix b/pkgs/by-name/so/socialscan/package.nix
new file mode 100644
index 000000000000..debbe0597ffd
--- /dev/null
+++ b/pkgs/by-name/so/socialscan/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.socialscan) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/so/solc-select/package.nix b/pkgs/by-name/so/solc-select/package.nix
new file mode 100644
index 000000000000..39f38656e9fb
--- /dev/null
+++ b/pkgs/by-name/so/solc-select/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.solc-select) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sp/speedtest-cli/package.nix b/pkgs/by-name/sp/speedtest-cli/package.nix
new file mode 100644
index 000000000000..402c245ccfe8
--- /dev/null
+++ b/pkgs/by-name/sp/speedtest-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.speedtest-cli) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sp/sphinx-autobuild/package.nix b/pkgs/by-name/sp/sphinx-autobuild/package.nix
new file mode 100644
index 000000000000..32b899d7e77c
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx-autobuild/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sphinx-autobuild) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sp/sphinx-serve/package.nix b/pkgs/by-name/sp/sphinx-serve/package.nix
new file mode 100644
index 000000000000..ad5c29114e3a
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx-serve/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sphinx-serve) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sp/sphinx/package.nix b/pkgs/by-name/sp/sphinx/package.nix
new file mode 100644
index 000000000000..0313b1a0f1d4
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sphinx) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sp/spyder/package.nix b/pkgs/by-name/sp/spyder/package.nix
new file mode 100644
index 000000000000..6dff62955f82
--- /dev/null
+++ b/pkgs/by-name/sp/spyder/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.spyder) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sq/sqlite-utils/package.nix b/pkgs/by-name/sq/sqlite-utils/package.nix
new file mode 100644
index 000000000000..adf67c10c90e
--- /dev/null
+++ b/pkgs/by-name/sq/sqlite-utils/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sqlite-utils) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sq/sqlmap/package.nix b/pkgs/by-name/sq/sqlmap/package.nix
new file mode 100644
index 000000000000..4a27409637fe
--- /dev/null
+++ b/pkgs/by-name/sq/sqlmap/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.sqlmap) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/st/staticjinja/package.nix b/pkgs/by-name/st/staticjinja/package.nix
new file mode 100644
index 000000000000..ecee86dc84a5
--- /dev/null
+++ b/pkgs/by-name/st/staticjinja/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.staticjinja) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/st/stm32loader/package.nix b/pkgs/by-name/st/stm32loader/package.nix
new file mode 100644
index 000000000000..2ee9192586d4
--- /dev/null
+++ b/pkgs/by-name/st/stm32loader/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.stm32loader) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/st/streamlit/package.nix b/pkgs/by-name/st/streamlit/package.nix
new file mode 100644
index 000000000000..b255a718240f
--- /dev/null
+++ b/pkgs/by-name/st/streamlit/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.streamlit) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/su/subzerod/package.nix b/pkgs/by-name/su/subzerod/package.nix
new file mode 100644
index 000000000000..cf6b2c3b2950
--- /dev/null
+++ b/pkgs/by-name/su/subzerod/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.subzerod) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sv/svg2tikz/package.nix b/pkgs/by-name/sv/svg2tikz/package.nix
new file mode 100644
index 000000000000..f3b80cd3e8f5
--- /dev/null
+++ b/pkgs/by-name/sv/svg2tikz/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.svg2tikz) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/sw/swiftclient/package.nix b/pkgs/by-name/sw/swiftclient/package.nix
new file mode 100644
index 000000000000..788e37bfaac3
--- /dev/null
+++ b/pkgs/by-name/sw/swiftclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-swiftclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ta/tabview/package.nix b/pkgs/by-name/ta/tabview/package.nix
new file mode 100644
index 000000000000..f446d156f6f8
--- /dev/null
+++ b/pkgs/by-name/ta/tabview/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.tabview) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ta/taxi-cli/package.nix b/pkgs/by-name/ta/taxi-cli/package.nix
new file mode 100644
index 000000000000..336b02a4dacd
--- /dev/null
+++ b/pkgs/by-name/ta/taxi-cli/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.taxi) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/te/terminaltexteffects/package.nix b/pkgs/by-name/te/terminaltexteffects/package.nix
new file mode 100644
index 000000000000..d12f01da3baf
--- /dev/null
+++ b/pkgs/by-name/te/terminaltexteffects/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.terminaltexteffects) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tr/translatepy/package.nix b/pkgs/by-name/tr/translatepy/package.nix
new file mode 100644
index 000000000000..dfceccbadfc9
--- /dev/null
+++ b/pkgs/by-name/tr/translatepy/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.translatepy) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tr/trezor-agent/package.nix b/pkgs/by-name/tr/trezor-agent/package.nix
new file mode 100644
index 000000000000..fd74b21692ab
--- /dev/null
+++ b/pkgs/by-name/tr/trezor-agent/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.trezor-agent) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tr/trezorctl/package.nix b/pkgs/by-name/tr/trezorctl/package.nix
new file mode 100644
index 000000000000..722952ad8b39
--- /dev/null
+++ b/pkgs/by-name/tr/trezorctl/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.trezor) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tr/troveclient/package.nix b/pkgs/by-name/tr/troveclient/package.nix
new file mode 100644
index 000000000000..e4edde93249a
--- /dev/null
+++ b/pkgs/by-name/tr/troveclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-troveclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tr/trytond/package.nix b/pkgs/by-name/tr/trytond/package.nix
new file mode 100644
index 000000000000..2fbc803fe1e6
--- /dev/null
+++ b/pkgs/by-name/tr/trytond/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.trytond) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tt/ttp/package.nix b/pkgs/by-name/tt/ttp/package.nix
new file mode 100644
index 000000000000..2361a38899cf
--- /dev/null
+++ b/pkgs/by-name/tt/ttp/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ttp) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/tw/twine/package.nix b/pkgs/by-name/tw/twine/package.nix
new file mode 100644
index 000000000000..0abf1cf0ab75
--- /dev/null
+++ b/pkgs/by-name/tw/twine/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.twine) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ue/ueberzug/package.nix b/pkgs/by-name/ue/ueberzug/package.nix
new file mode 100644
index 000000000000..df9f23982376
--- /dev/null
+++ b/pkgs/by-name/ue/ueberzug/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ueberzug) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/uf/ufolint/package.nix b/pkgs/by-name/uf/ufolint/package.nix
new file mode 100644
index 000000000000..2014b5fa47ee
--- /dev/null
+++ b/pkgs/by-name/uf/ufolint/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ufolint) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/un/unify/package.nix b/pkgs/by-name/un/unify/package.nix
new file mode 100644
index 000000000000..6a35bf392976
--- /dev/null
+++ b/pkgs/by-name/un/unify/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.unify) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/un/unrpa/package.nix b/pkgs/by-name/un/unrpa/package.nix
new file mode 100644
index 000000000000..90108a89e277
--- /dev/null
+++ b/pkgs/by-name/un/unrpa/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.unrpa) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/up/update-dotdee/package.nix b/pkgs/by-name/up/update-dotdee/package.nix
new file mode 100644
index 000000000000..f4fd48695988
--- /dev/null
+++ b/pkgs/by-name/up/update-dotdee/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.update-dotdee) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/us/usort/package.nix b/pkgs/by-name/us/usort/package.nix
new file mode 100644
index 000000000000..31c733685a8a
--- /dev/null
+++ b/pkgs/by-name/us/usort/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.usort) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vc/vcard/package.nix b/pkgs/by-name/vc/vcard/package.nix
new file mode 100644
index 000000000000..b96f1ef7fdfb
--- /dev/null
+++ b/pkgs/by-name/vc/vcard/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.vcard) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vd/vdirsyncer/package.nix b/pkgs/by-name/vd/vdirsyncer/package.nix
new file mode 100644
index 000000000000..0f00e7a257b2
--- /dev/null
+++ b/pkgs/by-name/vd/vdirsyncer/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.vdirsyncer) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vi/virtualenv-clone/package.nix b/pkgs/by-name/vi/virtualenv-clone/package.nix
new file mode 100644
index 000000000000..5f6cf9916de7
--- /dev/null
+++ b/pkgs/by-name/vi/virtualenv-clone/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.virtualenv-clone) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vi/virtualenv/package.nix b/pkgs/by-name/vi/virtualenv/package.nix
new file mode 100644
index 000000000000..e9993c995629
--- /dev/null
+++ b/pkgs/by-name/vi/virtualenv/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.virtualenv) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vl/vllm/package.nix b/pkgs/by-name/vl/vllm/package.nix
new file mode 100644
index 000000000000..04e8156fae1c
--- /dev/null
+++ b/pkgs/by-name/vl/vllm/package.nix
@@ -0,0 +1,14 @@
+{ lib, python312Packages, ... }@args:
+
+let
+  inherit (python312Packages.vllm) override;
+in
+python312Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python312Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vn/vncdo/package.nix b/pkgs/by-name/vn/vncdo/package.nix
new file mode 100644
index 000000000000..07848372ea1f
--- /dev/null
+++ b/pkgs/by-name/vn/vncdo/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.vncdo) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vp/vprof/package.nix b/pkgs/by-name/vp/vprof/package.nix
new file mode 100644
index 000000000000..9eb0ddf8cd3a
--- /dev/null
+++ b/pkgs/by-name/vp/vprof/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.vprof) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/vy/vyper/package.nix b/pkgs/by-name/vy/vyper/package.nix
new file mode 100644
index 000000000000..a5b42b393102
--- /dev/null
+++ b/pkgs/by-name/vy/vyper/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.vyper) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/wa/watcherclient/package.nix b/pkgs/by-name/wa/watcherclient/package.nix
new file mode 100644
index 000000000000..471adee4530b
--- /dev/null
+++ b/pkgs/by-name/wa/watcherclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-watcherclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/we/webssh/package.nix b/pkgs/by-name/we/webssh/package.nix
new file mode 100644
index 000000000000..47e19181b2b6
--- /dev/null
+++ b/pkgs/by-name/we/webssh/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.webssh) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/wf/wfuzz/package.nix b/pkgs/by-name/wf/wfuzz/package.nix
new file mode 100644
index 000000000000..3e6f3bb90803
--- /dev/null
+++ b/pkgs/by-name/wf/wfuzz/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.wfuzz) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/wh/whispers/package.nix b/pkgs/by-name/wh/whispers/package.nix
new file mode 100644
index 000000000000..c1c598a32a9e
--- /dev/null
+++ b/pkgs/by-name/wh/whispers/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.whispers) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/xd/xdot/package.nix b/pkgs/by-name/xd/xdot/package.nix
new file mode 100644
index 000000000000..50de39859f86
--- /dev/null
+++ b/pkgs/by-name/xd/xdot/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.xdot) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/xk/xkcdpass/package.nix b/pkgs/by-name/xk/xkcdpass/package.nix
new file mode 100644
index 000000000000..5378da8af4db
--- /dev/null
+++ b/pkgs/by-name/xk/xkcdpass/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.xkcdpass) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/xl/xlsx2csv/package.nix b/pkgs/by-name/xl/xlsx2csv/package.nix
new file mode 100644
index 000000000000..b87b91bc751b
--- /dev/null
+++ b/pkgs/by-name/xl/xlsx2csv/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.xlsx2csv) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/xm/xml2rfc/package.nix b/pkgs/by-name/xm/xml2rfc/package.nix
new file mode 100644
index 000000000000..f7dd4363116c
--- /dev/null
+++ b/pkgs/by-name/xm/xml2rfc/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.xml2rfc) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ya/yamale/package.nix b/pkgs/by-name/ya/yamale/package.nix
new file mode 100644
index 000000000000..c18ed60c3bd8
--- /dev/null
+++ b/pkgs/by-name/ya/yamale/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.yamale) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ya/yamllint/package.nix b/pkgs/by-name/ya/yamllint/package.nix
new file mode 100644
index 000000000000..06d29d56aaa0
--- /dev/null
+++ b/pkgs/by-name/ya/yamllint/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.yamllint) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/ya/yapf/package.nix b/pkgs/by-name/ya/yapf/package.nix
new file mode 100644
index 000000000000..5d8e33a76ebb
--- /dev/null
+++ b/pkgs/by-name/ya/yapf/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.yapf) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/yd/ydiff/package.nix b/pkgs/by-name/yd/ydiff/package.nix
new file mode 100644
index 000000000000..097e3116b241
--- /dev/null
+++ b/pkgs/by-name/yd/ydiff/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.ydiff) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/yo/youtube-dl-light/package.nix b/pkgs/by-name/yo/youtube-dl-light/package.nix
new file mode 100644
index 000000000000..cc8ab02ec8ca
--- /dev/null
+++ b/pkgs/by-name/yo/youtube-dl-light/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.youtube-dl-light) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/yo/youtube-dl/package.nix b/pkgs/by-name/yo/youtube-dl/package.nix
new file mode 100644
index 000000000000..810b8ab446fe
--- /dev/null
+++ b/pkgs/by-name/yo/youtube-dl/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.youtube-dl) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/yq/yq/package.nix b/pkgs/by-name/yq/yq/package.nix
new file mode 100644
index 000000000000..00b5737d33db
--- /dev/null
+++ b/pkgs/by-name/yq/yq/package.nix
@@ -0,0 +1,14 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.yq) override;
+in
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/by-name/zu/zunclient/package.nix b/pkgs/by-name/zu/zunclient/package.nix
new file mode 100644
index 000000000000..6d54aef9bdce
--- /dev/null
+++ b/pkgs/by-name/zu/zunclient/package.nix
@@ -0,0 +1,14 @@
+{ lib, python313Packages, ... }@args:
+
+let
+  inherit (python313Packages.python-zunclient) override;
+in
+python313Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python313Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c6db26d29989..ee5012a122a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -555,6 +555,7 @@ mapAliases {
   ethersync = warnAlias "'ethersync' has been renamed to 'teamtype'" teamtype; # Added 2025-10-31
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
+  Fabric = throw "'Fabric' has been renamed to by 'fabric'"; # Converted to throw 2025-10-27
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e60964e4e0e0..b1cc921c8a8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -273,16 +273,11 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  aocd = with python3Packages; toPythonApplication aocd;
-
-  cve = with python3Packages; toPythonApplication cvelib;
 
   basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
     opencv = opencv.override { enableGtk3 = true; };
   };
 
-  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
-
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
   # ValueError: ZIP does not support timestamps before 1980
@@ -342,8 +337,6 @@ with pkgs;
 
   dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
-  dinghy = with python3Packages; toPythonApplication dinghy;
-
   djgpp = djgpp_i586;
   djgpp_i586 = callPackage ../development/compilers/djgpp {
     targetArchitecture = "i586";
@@ -356,8 +349,6 @@ with pkgs;
     }
   );
 
-  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
-
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
   ebpf-verifier = callPackage ../tools/networking/ebpf-verifier {
@@ -374,8 +365,6 @@ with pkgs;
 
   kdePackages = callPackage ../kde { };
 
-  buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
-
   mumps-mpi = callPackage ../by-name/mu/mumps/package.nix { mpiSupport = true; };
 
   protoc-gen-grpc-web = callPackage ../development/tools/protoc-gen-grpc-web {
@@ -388,8 +377,6 @@ with pkgs;
 
   octodns-providers = octodns.providers;
 
-  oletools = with python3.pkgs; toPythonApplication oletools;
-
   ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
   ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
   ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
@@ -508,8 +495,6 @@ with pkgs;
 
   pe-bear = libsForQt5.callPackage ../applications/misc/pe-bear { };
 
-  magika = with python3Packages; toPythonApplication magika;
-
   mysql-shell = mysql-shell_8;
 
   inherit
@@ -972,10 +957,6 @@ with pkgs;
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acquire = with python3Packages; toPythonApplication acquire;
-
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
-
   opnplug = adlplug.override { type = "OPN"; };
 
   akkoma = callPackage ../by-name/ak/akkoma/package.nix {
@@ -1008,8 +989,6 @@ with pkgs;
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
 
-  aioblescan = with python3Packages; toPythonApplication aioblescan;
-
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku
     akkuPackages
@@ -1023,14 +1002,10 @@ with pkgs;
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
-  auditwheel = with python3Packages; toPythonApplication auditwheel;
-
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
     studioVariant = true;
   };
 
-  dehinter = with python3Packages; toPythonApplication dehinter;
-
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
   };
@@ -1049,10 +1024,6 @@ with pkgs;
     wlroots = wlroots_0_17;
   };
 
-  font-v = with python3Packages; toPythonApplication font-v;
-
-  fontbakery = with python3Packages; toPythonApplication fontbakery;
-
   genealogos-api = genealogos-cli.override {
     crate = "api";
   };
@@ -1087,22 +1058,14 @@ with pkgs;
     withUsdView = true;
   };
 
-  py7zr = with python3Packages; toPythonApplication py7zr;
-
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
-
-  shaperglot = with python3Packages; toPythonApplication shaperglot;
-
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  ufolint = with python3Packages; toPythonApplication ufolint;
-
   veikk-linux-driver-gui = libsForQt5.callPackage ../tools/misc/veikk-linux-driver-gui { };
 
   ventoy-full = ventoy.override {
@@ -1120,8 +1083,6 @@ with pkgs;
     defaultGuiType = "qt5";
   };
 
-  vprof = with python3Packages; toPythonApplication vprof;
-
   waydroid-nftables = waydroid.override { withNftables = true; };
 
   winbox = winbox3;
@@ -1194,16 +1155,10 @@ with pkgs;
     withpcre2 = false;
   };
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
-
   cgit = callPackage ../applications/version-management/cgit { };
 
   cgit-pink = callPackage ../applications/version-management/cgit/pink.nix { };
 
-  datalad = with python3Packages; toPythonApplication datalad;
-
-  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
-
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
   github-cli = gh;
@@ -1264,12 +1219,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
-
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
-
-  git-revise = with python3Packages; toPythonApplication git-revise;
-
   ### APPLICATIONS/EMULATORS
 
   _86Box-with-roms = _86Box.override {
@@ -1355,8 +1304,6 @@ with pkgs;
     in
     ppsspp.override argset;
 
-  py65 = with python3.pkgs; toPythonApplication py65;
-
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
     withWayland = true;
   };
@@ -1455,8 +1402,6 @@ with pkgs;
   };
   termite-unwrapped = callPackage ../applications/terminal-emulators/termite { };
 
-  twine = with python3Packages; toPythonApplication twine;
-
   inherit (callPackages ../development/tools/ammonite { })
     ammonite_2_12
     ammonite_2_13
@@ -1509,8 +1454,6 @@ with pkgs;
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
-  autoflake = with python3.pkgs; toPythonApplication autoflake;
-
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
   # Derivation's result is not used by nixpkgs. Useful for validation for
@@ -1555,8 +1498,6 @@ with pkgs;
 
   bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
 
-  blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
-
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
   bucklespring = bucklespring-x11;
 
@@ -1571,8 +1512,6 @@ with pkgs;
     buildbot-worker
     ;
 
-  certipy = with python3Packages; toPythonApplication certipy-ad;
-
   chipsec = callPackage ../tools/security/chipsec {
     kernel = null;
     withDriver = false;
@@ -1580,36 +1519,24 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
-
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader { };
 
-  corsair = with python3Packages; toPythonApplication corsair-scan;
-
   inherit (cue) writeCueValidator;
 
   dazel = python3Packages.callPackage ../development/tools/dazel { };
 
-  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
-
   deterministic-host-uname = deterministic-uname.override {
     forPlatform = stdenv.targetPlatform; # offset by 1 so it works in nativeBuildInputs
   };
 
-  dkimpy = with python3Packages; toPythonApplication dkimpy;
-
   esbuild = callPackage ../development/tools/esbuild { };
 
   esbuild_netlify = callPackage ../development/tools/esbuild/netlify.nix { };
 
-  libfx2 = with python3Packages; toPythonApplication fx2;
-
   flirc = libsForQt5.callPackage ../applications/video/flirc {
     readline = readline70;
   };
 
-  foxdot = with python3Packages; toPythonApplication foxdot;
-
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
   gammaray = qt6Packages.callPackage ../development/tools/gammaray { };
@@ -1622,10 +1549,6 @@ with pkgs;
 
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
-  github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
-
-  gistyc = with python3Packages; toPythonApplication gistyc;
-
   glances = python3Packages.callPackage ../applications/system/glances { };
 
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
@@ -1636,8 +1559,6 @@ with pkgs;
 
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
-  hwi = with python3Packages; toPythonApplication hwi;
-
   pass = callPackage ../tools/security/pass { };
 
   pass-nodmenu = callPackage ../tools/security/pass {
@@ -1689,8 +1610,6 @@ with pkgs;
     novacomd = callPackage ../development/mobile/webos/novacomd.nix { };
   };
 
-  apprise = with python3Packages; toPythonApplication apprise;
-
   asmrepl = callPackage ../development/interpreters/asmrepl { };
 
   avahi = callPackage ../development/libraries/avahi { };
@@ -1711,8 +1630,6 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  beautysh = with python3.pkgs; toPythonApplication beautysh;
-
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
     auditbeat7
     filebeat7
@@ -1727,8 +1644,6 @@ with pkgs;
   metricbeat = metricbeat7;
   packetbeat = packetbeat7;
 
-  biliass = with python3.pkgs; toPythonApplication biliass;
-
   charles = charles5;
   inherit (callPackages ../applications/networking/charles { })
     charles3
@@ -1747,10 +1662,6 @@ with pkgs;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
-  behave = with python3Packages; toPythonApplication behave;
-
-  blockdiag = with python3Packages; toPythonApplication blockdiag;
-
   boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
 
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
@@ -1805,16 +1716,8 @@ with pkgs;
       ;
   };
 
-  clevercsv = with python3Packages; toPythonApplication clevercsv;
-
-  cleanit = with python3Packages; toPythonApplication cleanit;
-
-  clickgen = with python3Packages; toPythonApplication clickgen;
-
   cloud-init = callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
-  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
-
   czkawka-full = czkawka.wrapper.override {
     extraPackages = [ ffmpeg ];
   };
@@ -1851,18 +1754,8 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  cot = with python3Packages; toPythonApplication cot;
-
-  crossplane = with python3Packages; toPythonApplication crossplane;
-
-  csv2md = with python3Packages; toPythonApplication csv2md;
-
   csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
 
-  dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
-
-  datasette = with python3Packages; toPythonApplication datasette;
-
   datovka = libsForQt5.callPackage ../applications/networking/datovka { };
 
   diagrams-builder = callPackage ../tools/graphics/diagrams-builder {
@@ -1914,8 +1807,6 @@ with pkgs;
 
   easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
 
-  easyocr = with python3.pkgs; toPythonApplication easyocr;
-
   element-web = callPackage ../by-name/el/element-web/package.nix {
     conf = config.element-web.conf or { };
   };
@@ -1933,8 +1824,6 @@ with pkgs;
 
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
-  latex2mathml = with python3Packages; toPythonApplication latex2mathml;
-
   pgf = pgf2;
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
@@ -1980,8 +1869,6 @@ with pkgs;
     inherit (darwin) libresolv;
   };
 
-  hocr-tools = with python3Packages; toPythonApplication hocr-tools;
-
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
 
   hypr = callPackage ../applications/window-managers/hyprwm/hypr {
@@ -2062,14 +1949,10 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
-
   jellyfin-media-player = libsForQt5.callPackage ../applications/video/jellyfin-media-player { };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
-  klaus = with python3Packages; toPythonApplication klaus;
-
   klipper = callPackage ../servers/klipper { };
 
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
@@ -2080,8 +1963,6 @@ with pkgs;
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
-  lexicon = with python3Packages; toPythonApplication dns-lexicon;
-
   lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
 
   # Less secure variant of lowdown for use inside Nix builds.
@@ -2089,14 +1970,10 @@ with pkgs;
     enableDarwinSandbox = false;
   };
 
-  kaggle = with python3Packages; toPythonApplication kaggle;
-
   maliit-framework = libsForQt5.callPackage ../applications/misc/maliit-framework { };
 
   maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
 
-  materialx = with python3Packages; toPythonApplication materialx;
-
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
   # example of an error which this fixes
@@ -2145,26 +2022,12 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
-
-  nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
-
-  nsz = with python3.pkgs; toPythonApplication nsz;
-
-  ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
-
   online-judge-template-generator =
     python3Packages.callPackage ../tools/misc/online-judge-template-generator
       { };
 
-  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
-
   inherit (ocamlPackages) patdiff;
 
-  patool = with python3Packages; toPythonApplication patool;
-
-  pixcat = with python3Packages; toPythonApplication pixcat;
-
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
 
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
@@ -2173,10 +2036,6 @@ with pkgs;
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
-  ropgadget = with python3Packages; toPythonApplication ropgadget;
-
-  scour = with python3Packages; toPythonApplication scour;
-
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
 
   inherit (callPackages ../servers/rainloop { })
@@ -2298,8 +2157,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  circus = with python310Packages; toPythonApplication circus;
-
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
     citrix_workspace_23_11_0
     citrix_workspace_24_02_0
@@ -2352,8 +2209,6 @@ with pkgs;
 
   collectd-data = callPackage ../tools/system/collectd/data.nix { };
 
-  unify = with python3Packages; toPythonApplication unify;
-
   usb-modeswitch-data = callPackage ../by-name/us/usb-modeswitch/data.nix { };
 
   persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
@@ -2428,8 +2283,6 @@ with pkgs;
         { };
   };
 
-  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
-
   bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
 
   calyx-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
@@ -2438,8 +2291,6 @@ with pkgs;
 
   cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };
 
-  cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
-
   ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
 
   clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
@@ -2585,8 +2436,6 @@ with pkgs;
 
   uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
 
-  xkcdpass = with python3Packages; toPythonApplication xkcdpass;
-
   zonemaster-cli = perlPackages.ZonemasterCLI;
 
   ### DEVELOPMENT / EMSCRIPTEN
@@ -2623,14 +2472,10 @@ with pkgs;
 
   evtest-qt = libsForQt5.callPackage ../applications/misc/evtest-qt { };
 
-  executor = with python3Packages; toPythonApplication executor;
-
   exiftool = perlPackages.ImageExifTool;
 
   expect = tclPackages.expect;
 
-  Fabric = with python3Packages; toPythonApplication fabric;
-
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
   fcitx5 = callPackage ../tools/inputmethods/fcitx5 { };
@@ -2728,8 +2573,6 @@ with pkgs;
 
   gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
 
-  gawd = python3Packages.toPythonApplication python3Packages.gawd;
-
   gawk = callPackage ../tools/text/gawk {
     inherit (darwin) locale;
   };
@@ -2741,8 +2584,6 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
-
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
     gitlabEnterprise = true;
   };
@@ -2840,16 +2681,10 @@ with pkgs;
     with-gce = true;
   };
 
-  google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
-
-  gdown = with python3Packages; toPythonApplication gdown;
-
   gpt4all-cuda = gpt4all.override {
     cudaSupport = true;
   };
 
-  gprof2dot = with python3Packages; toPythonApplication gprof2dot;
-
   grails = callPackage ../development/web/grails { jdk = null; };
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
@@ -2897,10 +2732,6 @@ with pkgs;
     stdenv = stdenv_32bit;
   };
 
-  gruut = with python3.pkgs; toPythonApplication gruut;
-
-  gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
-
   gssdp = callPackage ../development/libraries/gssdp { };
 
   gssdp_1_6 = callPackage ../development/libraries/gssdp/1.6.nix { };
@@ -2913,16 +2744,12 @@ with pkgs;
 
   gupnp_1_6 = callPackage ../development/libraries/gupnp/1.6.nix { };
 
-  gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
-
   gzip = callPackage ../tools/compression/gzip { };
 
   haskell-language-server =
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
 
-  hassil = with python3Packages; toPythonApplication hassil;
-
   haste-client = callPackage ../tools/misc/haste-client { };
 
   halide = callPackage ../development/compilers/halide {
@@ -2970,16 +2797,10 @@ with pkgs;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
 
-  hpccm = with python3Packages; toPythonApplication hpccm;
-
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
-  httpie = with python3Packages; toPythonApplication httpie;
-
   hue-plus = libsForQt5.callPackage ../applications/misc/hue-plus { };
 
-  humanfriendly = with python3Packages; toPythonApplication humanfriendly;
-
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
   hyphen = callPackage ../development/libraries/hyphen { };
@@ -3007,24 +2828,14 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
-
   infisical = callPackage ../development/tools/infisical { };
 
   input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
 
-  internetarchive = with python3Packages; toPythonApplication internetarchive;
-
-  iocextract = with python3Packages; toPythonApplication iocextract;
-
-  iocsearcher = with python3Packages; toPythonApplication iocsearcher;
-
   iperf2 = callPackage ../tools/networking/iperf/2.nix { };
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  i-pi = with python3Packages; toPythonApplication i-pi;
-
   # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
 
@@ -3048,20 +2859,10 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jc = with python3Packages; toPythonApplication jc;
-
-  jello = with python3Packages; toPythonApplication jello;
-
   jl = haskellPackages.jl;
 
   jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
 
-  jpylyzer = with python3Packages; toPythonApplication jpylyzer;
-
-  jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
-
-  json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
-
   jupyter = callPackage ../applications/editors/jupyter { };
 
   jupyter-all = jupyter.override {
@@ -3089,8 +2890,6 @@ with pkgs;
 
   kaffeine = libsForQt5.callPackage ../applications/video/kaffeine { };
 
-  keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
-
   keybase = callPackage ../tools/security/keybase { };
 
   kbfs = callPackage ../tools/security/keybase/kbfs.nix { };
@@ -3151,16 +2950,8 @@ with pkgs;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
-  maubot = with python3Packages; toPythonApplication maubot;
-
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
-  m2r = with python3Packages; toPythonApplication m2r;
-
-  md2gemini = with python3.pkgs; toPythonApplication md2gemini;
-
-  md2pdf = with python3Packages; toPythonApplication md2pdf;
-
   mdcat = callPackage ../tools/text/mdcat {
     inherit (python3Packages) ansi2html;
   };
@@ -3171,8 +2962,6 @@ with pkgs;
 
   mhonarc = perlPackages.MHonArc;
 
-  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
-
   netdata = callPackage ../tools/system/netdata {
     protobuf = protobuf_21;
   };
@@ -3230,10 +3019,6 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
-  ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
-
-  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
-
   inherit (callPackage ../development/tools/lerna { })
     lerna_6
     lerna_8
@@ -3320,8 +3105,6 @@ with pkgs;
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
-  liquidctl = with python3Packages; toPythonApplication liquidctl;
-
   xz = callPackage ../tools/compression/xz { };
 
   madlang = haskell.lib.compose.justStaticExecutables haskellPackages.madlang;
@@ -3333,8 +3116,6 @@ with pkgs;
     mangohud32 = pkgsi686Linux.mangohud;
   };
 
-  marimo = with python3Packages; toPythonApplication marimo;
-
   mecab =
     let
       mecab-nodic = callPackage ../tools/text/mecab/nodic.nix { };
@@ -3347,8 +3128,6 @@ with pkgs;
 
   mbutil = python310Packages.callPackage ../applications/misc/mbutil { };
 
-  mcstatus = with python3Packages; toPythonApplication mcstatus;
-
   miniupnpd = callPackage ../tools/networking/miniupnpd { };
 
   miniupnpd-nftables = callPackage ../tools/networking/miniupnpd { firewall = "nftables"; };
@@ -3361,16 +3140,12 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  mitmproxy = with python3Packages; toPythonApplication mitmproxy;
-
   mjpegtoolsFull = mjpegtools.override {
     withMinimal = false;
   };
 
   mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
 
-  molecule = with python3Packages; toPythonApplication molecule;
-
   moreutils = callPackage ../tools/misc/moreutils {
     docbook-xsl = docbook_xsl;
   };
@@ -3446,8 +3221,6 @@ with pkgs;
     nomad_1_10
     ;
 
-  nth = with python3Packages; toPythonApplication name-that-hash;
-
   nvchecker =
     with python3Packages;
     toPythonApplication (
@@ -3498,8 +3271,6 @@ with pkgs;
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
 
-  nwdiag = with python3Packages; toPythonApplication nwdiag;
-
   nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };
 
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
@@ -3508,12 +3279,8 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  ome_zarr = with python3Packages; toPythonApplication ome-zarr;
-
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
-
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
 
   openmvs = callPackage ../applications/science/misc/openmvs {
@@ -3569,8 +3336,6 @@ with pkgs;
 
   namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
 
-  update-dotdee = with python3Packages; toPythonApplication update-dotdee;
-
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
 
   update-resolv-conf = callPackage ../tools/networking/openvpn/update-resolv-conf.nix { };
@@ -3639,8 +3404,6 @@ with pkgs;
 
   pdd = python3Packages.callPackage ../tools/misc/pdd { };
 
-  pdfminer = with python3Packages; toPythonApplication pdfminer-six;
-
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
 
   pdsh = callPackage ../tools/networking/pdsh {
@@ -3689,8 +3452,6 @@ with pkgs;
 
   plexRaw = callPackage ../servers/plex/raw.nix { };
 
-  tabview = with python3Packages; toPythonApplication tabview;
-
   tautulli = python3Packages.callPackage ../servers/tautulli { };
 
   plfit = callPackage ../by-name/pl/plfit/package.nix {
@@ -3714,22 +3475,6 @@ with pkgs;
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
 
-  pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
-
-  pyinfra = with python3Packages; toPythonApplication pyinfra;
-
-  pylint = with python3Packages; toPythonApplication pylint;
-
-  pyocd = with python3Packages; toPythonApplication pyocd;
-
-  pypass = with python3Packages; toPythonApplication pypass;
-
-  pydeps = with python3Packages; toPythonApplication pydeps;
-
-  pywal = with python3Packages; toPythonApplication pywal;
-
-  remarshal = with python3Packages; toPythonApplication remarshal;
-
   riseup-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
     provider = "riseup";
   };
@@ -3761,12 +3506,6 @@ with pkgs;
 
   radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
 
-  rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
-
-  rapidgzip = with python3Packages; toPythonApplication rapidgzip;
-
-  ratarmount = with python3Packages; toPythonApplication ratarmount;
-
   retext = qt6Packages.callPackage ../applications/editors/retext { };
 
   inherit (callPackage ../tools/security/rekor { })
@@ -3774,10 +3513,6 @@ with pkgs;
     rekor-server
     ;
 
-  rst2pdf = with python3Packages; toPythonApplication rst2pdf;
-
-  rstcheck = with python3Packages; toPythonApplication rstcheck;
-
   rstcheckWithSphinx = rstcheck.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.sphinx;
   });
@@ -3795,16 +3530,12 @@ with pkgs;
 
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
 
-  reptor = with python3.pkgs; toPythonApplication reptor;
-
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
   inherit (callPackage ../development/misc/resholve { })
     resholve
     ;
 
-  reuse = with python3.pkgs; toPythonApplication reuse;
-
   rmlint = callPackage ../tools/misc/rmlint {
     inherit (python3Packages) sphinx;
   };
@@ -3827,10 +3558,6 @@ with pkgs;
 
   s3cmd = python3Packages.callPackage ../tools/networking/s3cmd { };
 
-  s3-credentials = with python3Packages; toPythonApplication s3-credentials;
-
-  safety-cli = with python3.pkgs; toPythonApplication safety;
-
   sasview = libsForQt5.callPackage ../applications/science/misc/sasview { };
 
   saunafs = callPackage ../by-name/sa/saunafs/package.nix {
@@ -3844,17 +3571,10 @@ with pkgs;
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
-  semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
   inherit (semgrep.passthru) semgrep-core;
 
-  seqdiag = with python3Packages; toPythonApplication seqdiag;
-
   shellify = haskellPackages.shellify.bin;
 
-  shiv = with python3Packages; toPythonApplication shiv;
-
-  slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
-
   # aka., pgp-tools
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
@@ -3890,10 +3610,6 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
-  stm32loader = with python3Packages; toPythonApplication stm32loader;
-
-  solc-select = with python3Packages; toPythonApplication solc-select;
-
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
 
   sshfs = sshfs-fuse; # added 2017-08-14
@@ -3915,8 +3631,6 @@ with pkgs;
     openssl = openssl.override { withZlib = true; };
   };
 
-  staticjinja = with python3.pkgs; toPythonApplication staticjinja;
-
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
 
   stutter = haskell.lib.compose.justStaticExecutables haskellPackages.stutter;
@@ -3929,8 +3643,6 @@ with pkgs;
 
   su = shadow.su;
 
-  subzerod = with python3Packages; toPythonApplication subzerod;
-
   system-config-printer = callPackage ../tools/misc/system-config-printer {
     libxml2 = libxml2Python;
   };
@@ -3985,22 +3697,12 @@ with pkgs;
 
   trackma-qt = trackma.override { withQT = true; };
 
-  trezorctl = with python3Packages; toPythonApplication trezor;
-
-  trezor-agent = with python3Packages; toPythonApplication trezor-agent;
-
-  ttp = with python3.pkgs; toPythonApplication ttp;
-
   trace-cmd = callPackage ../os-specific/linux/trace-cmd { };
 
   kernelshark = qt6Packages.callPackage ../os-specific/linux/trace-cmd/kernelshark.nix { };
 
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
-  translatepy = with python3.pkgs; toPythonApplication translatepy;
-
-  trytond = with python3Packages; toPythonApplication trytond;
-
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
   twilight = callPackage ../tools/graphics/twilight {
@@ -4020,10 +3722,6 @@ with pkgs;
 
   unetbootin = libsForQt5.callPackage ../tools/cd-dvd/unetbootin { };
 
-  unrpa = with python3Packages; toPythonApplication unrpa;
-
-  usort = with python3Packages; toPythonApplication usort;
-
   vacuum = libsForQt5.callPackage ../applications/networking/instant-messengers/vacuum { };
 
   video2midi = callPackage ../tools/audio/video2midi {
@@ -4134,8 +3832,6 @@ with pkgs;
   varnishPackages = varnish77Packages;
   varnish = varnishPackages.varnish;
 
-  vncdo = with python3Packages; toPythonApplication vncdo;
-
   # An alias to work around the splicing incidents
   # Related:
   # https://github.com/NixOS/nixpkgs/issues/204303
@@ -4159,8 +3855,6 @@ with pkgs;
 
   xdeltaUnstable = callPackage ../tools/compression/xdelta/unstable.nix { };
 
-  xdot = with python3Packages; toPythonApplication xdot;
-
   libxfs = xfsprogs.dev;
 
   xmlto = callPackage ../tools/typesetting/xmlto {
@@ -4173,8 +3867,6 @@ with pkgs;
     inherit (texFunctions) fontsConf;
   };
 
-  yapf = with python3Packages; toPythonApplication yapf;
-
   yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
   yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_4;
@@ -4193,8 +3885,6 @@ with pkgs;
     fixup_yarn_lock
     ;
 
-  yamllint = with python3Packages; toPythonApplication yamllint;
-
   # To expose more packages for Yi, override the extraPackages arg.
   yi = callPackage ../applications/editors/yi/wrapper.nix { };
 
@@ -4232,8 +3922,6 @@ with pkgs;
 
   fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
 
-  powerline = with python3Packages; toPythonApplication powerline;
-
   ### DEVELOPMENT / COMPILERS
   temurin-bin-25 = javaPackages.compiler.temurin-bin.jdk-25;
   temurin-jre-bin-25 = javaPackages.compiler.temurin-bin.jre-25;
@@ -4384,8 +4072,6 @@ with pkgs;
     else
       callPackage ../development/compilers/fbc { };
 
-  filecheck = with python3Packages; toPythonApplication filecheck;
-
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
   flutterPackages-source = recurseIntoAttrs (
     callPackage ../development/compilers/flutter { useNixpkgsEngine = true; }
@@ -5312,15 +4998,11 @@ with pkgs;
     icu = icu67;
   };
 
-  vcard = python3Packages.toPythonApplication python3Packages.vcard;
-
   inherit (callPackage ../development/compilers/vala { })
     vala_0_56
     vala
     ;
 
-  vyper = with python3Packages; toPythonApplication vyper;
-
   wrapCCWith =
     {
       cc,
@@ -5812,12 +5494,8 @@ with pkgs;
 
   pythonDocs = recurseIntoAttrs (callPackage ../development/interpreters/python/cpython/docs { });
 
-  svg2tikz = with python3.pkgs; toPythonApplication svg2tikz;
-
   poetryPlugins = recurseIntoAttrs poetry.plugins;
 
-  pipx = with python3.pkgs; toPythonApplication pipx;
-
   pipewire = callPackage ../development/libraries/pipewire {
     # ffmpeg depends on SDL2 which depends on pipewire by default.
     # Break the cycle by depending on ffmpeg-headless.
@@ -5971,10 +5649,7 @@ with pkgs;
     alloy
     ;
 
-  anybadge = with python3Packages; toPythonApplication anybadge;
-
   ansible = ansible_2_19;
-  ansible_2_19 = python3Packages.toPythonApplication python3Packages.ansible-core;
   ansible_2_18 = python3Packages.toPythonApplication (
     python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
       version = "2.18.8";
@@ -6006,8 +5681,6 @@ with pkgs;
     })
   );
 
-  ansible-builder = with python3Packages; toPythonApplication ansible-builder;
-
   yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
@@ -6049,8 +5722,6 @@ with pkgs;
 
   libastyle = astyle.override { asLibrary = true; };
 
-  aws-adfs = with python3Packages; toPythonApplication aws-adfs;
-
   electron-source = callPackage ../development/tools/electron { };
 
   inherit (callPackages ../development/tools/electron/binary { })
@@ -6097,8 +5768,6 @@ with pkgs;
 
   automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
 
-  bandit = with python3Packages; toPythonApplication bandit;
-
   bazel = bazel_7;
 
   bazel_7 = callPackage ../by-name/ba/bazel_7/package.nix {
@@ -6198,10 +5867,6 @@ with pkgs;
     wrapGas = true;
   };
 
-  black = with python3Packages; toPythonApplication black;
-
-  black-macchiato = with python3Packages; toPythonApplication black-macchiato;
-
   buck = callPackage ../development/tools/build-managers/buck {
     python3 = python311;
   };
@@ -6229,8 +5894,6 @@ with pkgs;
   libbpf = callPackage ../os-specific/linux/libbpf { };
   libbpf_0 = callPackage ../os-specific/linux/libbpf/0.x.nix { };
 
-  bundlewrap = with python3.pkgs; toPythonApplication bundlewrap;
-
   # Wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
   #    replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
@@ -6292,8 +5955,6 @@ with pkgs;
 
   chruby = callPackage ../development/tools/misc/chruby { rubies = null; };
 
-  cookiecutter = with python3Packages; toPythonApplication cookiecutter;
-
   ctags = callPackage ../development/tools/misc/ctags { };
 
   ctagsWrapped = callPackage ../development/tools/misc/ctags/wrapped.nix { };
@@ -6323,14 +5984,10 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  credstash = with python3Packages; toPythonApplication credstash;
-
   creduce = callPackage ../development/tools/misc/creduce {
     inherit (llvmPackages_18) llvm libclang;
   };
 
-  css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
-
   cvise = python3Packages.callPackage ../development/tools/misc/cvise {
     # cvise needs a port to latest llvm-21:
     #   https://github.com/marxin/cvise/issues/340
@@ -6342,8 +5999,6 @@ with pkgs;
     includeUnfree = true;
   };
 
-  dbt = with python3Packages; toPythonApplication dbt-core;
-
   devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo124Module; };
 
   libcxx = llvmPackages.libcxx;
@@ -6395,12 +6050,6 @@ with pkgs;
         binutils = binutils;
       };
 
-  docutils = with python3Packages; toPythonApplication docutils;
-
-  doit = with python3Packages; toPythonApplication doit;
-
-  dot2tex = with python3.pkgs; toPythonApplication dot2tex;
-
   doxygen = callPackage ../development/tools/documentation/doxygen {
     qt6 = null;
   };
@@ -6449,8 +6098,6 @@ with pkgs;
   gradle_9 = gradle-packages.gradle_9.wrapped;
   gradle = gradle-packages.gradle.wrapped;
 
-  griffe = with python3Packages; toPythonApplication griffe;
-
   gwrap = g-wrap;
   g-wrap = callPackage ../by-name/g-/g-wrap/package.nix {
     guile = guile_2_2;
@@ -6479,8 +6126,6 @@ with pkgs;
     inochi-session
     ;
 
-  jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
-
   kustomize = callPackage ../development/tools/kustomize { };
 
   kustomize_3 = callPackage ../development/tools/kustomize/3.nix { };
@@ -6499,8 +6144,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  lit = with python3Packages; toPythonApplication lit;
-
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
 
   maven3 = maven;
@@ -6521,8 +6164,6 @@ with pkgs;
   minizinc = callPackage ../development/tools/minizinc { };
   minizincide = qt6Packages.callPackage ../development/tools/minizinc/ide.nix { };
 
-  mkdocs = with python3Packages; toPythonApplication mkdocs;
-
   mold-wrapped = wrapBintoolsWith {
     bintools = mold;
     extraBuildCommands = ''
@@ -6560,10 +6201,6 @@ with pkgs;
 
   obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
 
-  openai = with python3Packages; toPythonApplication openai;
-
-  openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
-
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
     src = fetchFromGitHub {
@@ -6594,8 +6231,6 @@ with pkgs;
 
   patchelfUnstable = lowPrio (callPackage ../development/tools/misc/patchelf/unstable.nix { });
 
-  pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
-
   pkgconf-unwrapped = libpkgconf;
 
   pkgconf = callPackage ../build-support/pkg-config-wrapper {
@@ -6617,18 +6252,12 @@ with pkgs;
 
   portableService = callPackage ../build-support/portable-service { };
 
-  pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
-
   premake4 = callPackage ../development/tools/misc/premake { };
 
   premake5 = callPackage ../development/tools/misc/premake/5.nix { };
 
   premake = premake4;
 
-  pycobertura = with python3Packages; toPythonApplication pycobertura;
-
-  pycritty = with python3Packages; toPythonApplication pycritty;
-
   qtcreator = qt6Packages.callPackage ../development/tools/qtcreator {
     llvmPackages = llvmPackages_21;
     stdenv = llvmPackages_21.stdenv;
@@ -6657,8 +6286,6 @@ with pkgs;
 
   inherit (regclient) regbot regctl regsync;
 
-  reno = with python312Packages; toPythonApplication reno;
-
   replace-secret = callPackage ../build-support/replace-secret/replace-secret.nix { };
 
   inherit (callPackage ../development/tools/replay-io { })
@@ -6670,8 +6297,6 @@ with pkgs;
     rescript-editor-analysis = vscode-extensions.chenglou92.rescript-vscode.rescript-editor-analysis;
   };
 
-  rnginline = with python3Packages; toPythonApplication rnginline;
-
   rr = callPackage ../development/tools/analysis/rr { };
 
   muonStandalone = muon.override {
@@ -6706,8 +6331,6 @@ with pkgs;
   # pandoc takes long to build and documentation isn't needed for just running the cli
   shellcheck-minimal = haskell.lib.compose.justStaticExecutables shellcheck.unwrapped;
 
-  speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
-
   splint = callPackage ../development/tools/analysis/splint {
     flex = flex_2_5_35;
   };
@@ -6721,10 +6344,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
-
-  sqlmap = with python3Packages; toPythonApplication sqlmap;
-
   c0 = callPackage ../development/compilers/c0 {
     stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
   };
@@ -6812,14 +6431,6 @@ with pkgs;
 
   xxdiff-tip = xxdiff;
 
-  yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
-
-  mypy = with python3Packages; toPythonApplication mypy;
-
-  mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
-
-  basedmypy = with python3Packages; toPythonApplication basedmypy;
-
   ### DEVELOPMENT / LIBRARIES
 
   abseil-cpp_202103 = callPackage ../development/libraries/abseil-cpp/202103.nix { };
@@ -6836,12 +6447,8 @@ with pkgs;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
 
-  ansi2html = with python3.pkgs; toPythonApplication ansi2html;
-
   appstream = callPackage ../development/libraries/appstream { };
 
-  argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
-
   asio_1_10 = callPackage ../development/libraries/asio/1.10.nix { };
   asio = callPackage ../development/libraries/asio { };
 
@@ -7134,8 +6741,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  ghp-import = with python3Packages; toPythonApplication ghp-import;
-
   ghcid = haskellPackages.ghcid.bin;
 
   graphia = qt6Packages.callPackage ../applications/science/misc/graphia { };
@@ -7469,8 +7074,6 @@ with pkgs;
 
   icu = icu76;
 
-  idasen = with python3Packages; toPythonApplication idasen;
-
   imlib2Full = imlib2.override {
     # Compilation error on Darwin with librsvg. For more information see:
     # https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
@@ -7678,8 +7281,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  libretranslate = with python3.pkgs; toPythonApplication libretranslate;
-
   librsb = callPackage ../development/libraries/librsb {
     # Taken from https://build.opensuse.org/package/view_file/science/librsb/librsb.spec
     memHierarchy = "L3:16/64/8192K,L2:16/64/2048K,L1:8/64/16K";
@@ -7989,8 +7590,6 @@ with pkgs;
 
   mpeg2dec = libmpeg2;
 
-  msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
-
   mpich = callPackage ../development/libraries/mpich {
     automake = automake116x;
     ch4backend = libfabric;
@@ -8001,8 +7600,6 @@ with pkgs;
     withPm = [ ];
   };
 
-  mygpoclient = with python3.pkgs; toPythonApplication mygpoclient;
-
   nanovna-saver = libsForQt5.callPackage ../applications/science/electronics/nanovna-saver { };
 
   nemo-qml-plugin-dbus = libsForQt5.callPackage ../development/libraries/nemo-qml-plugin-dbus { };
@@ -8119,22 +7716,9 @@ with pkgs;
   opencolorio = callPackage ../development/libraries/opencolorio { };
   opencolorio_1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
 
-  openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
   });
-  barbicanclient = with python313Packages; toPythonApplication python-barbicanclient;
-  glanceclient = with python313Packages; toPythonApplication python-glanceclient;
-  heatclient = with python313Packages; toPythonApplication python-heatclient;
-  ironicclient = with python313Packages; toPythonApplication python-ironicclient;
-  magnumclient = with python313Packages; toPythonApplication python-magnumclient;
-  manilaclient = with python313Packages; toPythonApplication python-manilaclient;
-  mistralclient = with python313Packages; toPythonApplication python-mistralclient;
-  neutronclient = with python313Packages; toPythonApplication python-neutronclient;
-  swiftclient = with python313Packages; toPythonApplication python-swiftclient;
-  troveclient = with python313Packages; toPythonApplication python-troveclient;
-  watcherclient = with python313Packages; toPythonApplication python-watcherclient;
-  zunclient = with python313Packages; toPythonApplication python-zunclient;
 
   inherit (callPackages ../by-name/li/libressl { })
     libressl_4_1
@@ -8343,8 +7927,6 @@ with pkgs;
 
   readline = callPackage ../development/libraries/readline/8.3.nix { };
 
-  readmdict = with python3Packages; toPythonApplication readmdict;
-
   kissfftFloat = kissfft.override {
     datatype = "float";
   };
@@ -8438,8 +8020,6 @@ with pkgs;
 
   sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
 
-  sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
-
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix { };
 
   simavr = callPackage ../development/tools/simavr {
@@ -8522,12 +8102,6 @@ with pkgs;
     fftw = fftwFloat;
   };
 
-  sphinx = with python3Packages; toPythonApplication sphinx;
-
-  sphinx-autobuild = with python3Packages; toPythonApplication sphinx-autobuild;
-
-  sphinx-serve = with python3Packages; toPythonApplication sphinx-serve;
-
   inherit (python3Packages) sphinxHook;
 
   suwidgets = libsForQt5.callPackage ../applications/radio/suwidgets { };
@@ -8602,7 +8176,6 @@ with pkgs;
 
   # Temporarily use python 3.12
   # See: https://github.com/vllm-project/vllm/issues/12083
-  vllm = with python312Packages; toPythonApplication vllm;
 
   vte-gtk4 = vte.override {
     gtkVersion = "4";
@@ -9098,8 +8671,6 @@ with pkgs;
   dnsutils = bind.dnsutils;
   dig = lib.addMetaAttrs { mainProgram = "dig"; } bind.dnsutils;
 
-  clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
-
   couchdb3 = callPackage ../servers/http/couchdb/3.nix {
     erlang = beamMinimalPackages.erlang;
   };
@@ -9119,8 +8690,6 @@ with pkgs;
 
   diod = callPackage ../servers/diod { lua = lua5_1; };
 
-  dodgy = with python3Packages; toPythonApplication dodgy;
-
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
@@ -9283,8 +8852,6 @@ with pkgs;
     mullvad
     ;
 
-  mullvad-closest = with python3Packages; toPythonApplication mullvad-closest;
-
   napalm =
     with python3Packages;
     toPythonApplication (
@@ -9605,8 +9172,6 @@ with pkgs;
 
   spf-engine = python3.pkgs.callPackage ../servers/mail/spf-engine { };
 
-  pypiserver = with python3Packages; toPythonApplication pypiserver;
-
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
   rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix {
@@ -9636,8 +9201,6 @@ with pkgs;
 
   sambaFull = samba4Full;
 
-  scalene = with python3Packages; toPythonApplication scalene;
-
   shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
 
   shairport-sync-airplay2 = shairport-sync.override {
@@ -9672,10 +9235,6 @@ with pkgs;
 
   tomcat = tomcat11;
 
-  virtualenv = with python3Packages; toPythonApplication virtualenv;
-
-  virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
-
   quartz-wm = callPackage ../servers/x11/quartz-wm {
     stdenv = clangStdenv;
   };
@@ -10293,8 +9852,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  androguard = with python3.pkgs; toPythonApplication androguard;
-
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
   bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
@@ -10457,8 +10014,6 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  papis = with python3Packages; toPythonApplication papis;
-
   polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
 
   qogir-kde = libsForQt5.callPackage ../data/themes/qogir-kde { };
@@ -10515,8 +10070,6 @@ with pkgs;
 
   xkeyboard_config = xkeyboard-config;
 
-  xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
-
   ### APPLICATIONS / GIS
 
   qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };
@@ -10570,8 +10123,6 @@ with pkgs;
   apngasm = callPackage ../applications/graphics/apngasm { };
   apngasm_2 = callPackage ../applications/graphics/apngasm/2.nix { };
 
-  arelle = with python3Packages; toPythonApplication arelle;
-
   astroid = callPackage ../applications/networking/mailreaders/astroid {
     vim = vim-full.override { features = "normal"; };
     protobuf = protobuf_21;
@@ -10642,8 +10193,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  breezy = with python3Packages; toPythonApplication breezy;
-
   calcmysky = qt6Packages.callPackage ../applications/science/astronomy/calcmysky { };
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
@@ -10664,8 +10213,6 @@ with pkgs;
 
   cdparanoia = cdparanoiaIII;
 
-  cdxj-indexer = with python3Packages; toPythonApplication cdxj-indexer;
-
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
   chuck = callPackage ../applications/audio/chuck {
@@ -11089,8 +10636,6 @@ with pkgs;
 
   manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
 
-  minari = python3Packages.toPythonApplication python3Packages.minari;
-
   mindforger = libsForQt5.callPackage ../applications/editors/mindforger { };
 
   molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
@@ -11113,8 +10658,6 @@ with pkgs;
 
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
-  hachoir = with python3Packages; toPythonApplication hachoir;
-
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
 
   hydrogen-web-unwrapped =
@@ -11138,7 +10681,6 @@ with pkgs;
         haskell.lib.compose.justStaticExecutables
     )
       haskellPackages.hledger-web;
-  hledger-utils = with python3.pkgs; toPythonApplication hledger-utils;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
@@ -11150,16 +10692,12 @@ with pkgs;
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
-  hyperglot = with python3Packages; toPythonApplication hyperglot;
-
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
-  pinboard = with python3Packages; toPythonApplication pinboard;
-
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
   pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
@@ -11333,8 +10871,6 @@ with pkgs;
     }
   );
 
-  img2pdf = with python3Packages; toPythonApplication img2pdf;
-
   inkscape = callPackage ../applications/graphics/inkscape {
     lcms = lcms2;
   };
@@ -11515,8 +11051,6 @@ with pkgs;
     openexr = openexr_2;
   };
 
-  luddite = with python3Packages; toPythonApplication luddite;
-
   lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
     inherit (pkgs) meson;
   };
@@ -11530,8 +11064,6 @@ with pkgs;
 
   lyx = libsForQt5.callPackage ../applications/misc/lyx { };
 
-  magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
-
   magnetophonDSP = recurseIntoAttrs {
     CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
     CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
@@ -11683,8 +11215,6 @@ with pkgs;
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
-  pijuice = with python3Packages; toPythonApplication pijuice;
-
   pinegrow6 = callPackage ../applications/editors/pinegrow { pinegrowVersion = "6"; };
 
   pinegrow = callPackage ../applications/editors/pinegrow { };
@@ -11695,8 +11225,6 @@ with pkgs;
 
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
 
-  pnglatex = with python3Packages; toPythonApplication pnglatex;
-
   polybarFull = polybar.override {
     alsaSupport = true;
     githubSupport = true;
@@ -11724,8 +11252,6 @@ with pkgs;
     softmaker-office-nx
     ;
 
-  taxi-cli = with python3Packages; toPythonApplication taxi;
-
   imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix {
     lua = lua5;
   };
@@ -11807,8 +11333,6 @@ with pkgs;
 
   organicmaps = qt6Packages.callPackage ../applications/misc/organicmaps { };
 
-  openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
-
   orpie = callPackage ../applications/misc/orpie {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
@@ -12090,12 +11614,8 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
-  maestral = with python3Packages; toPythonApplication maestral;
-
   maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
 
-  myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
-
   libstrangle = callPackage ../tools/X11/libstrangle {
     stdenv = stdenv_32bit;
   };
@@ -12126,8 +11646,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  socialscan = with python3.pkgs; toPythonApplication socialscan;
-
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
     audioBackend = "pulse";
   };
@@ -12230,8 +11748,6 @@ with pkgs;
 
   termdown = python3Packages.callPackage ../applications/misc/termdown { };
 
-  terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
-
   inherit
     (callPackage ../applications/graphics/tesseract {
     })
@@ -12339,8 +11855,6 @@ with pkgs;
 
   typstPackages = typst.packages;
 
-  ueberzug = with python3Packages; toPythonApplication ueberzug;
-
   uefitoolPackages = recurseIntoAttrs (callPackage ../tools/system/uefitool/variants.nix { });
   uefitool = uefitoolPackages.new-engine;
 
@@ -12361,8 +11875,6 @@ with pkgs;
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
-  vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
-
   vim = vimUtils.makeCustomizable (
     callPackage ../applications/editors/vim {
     }
@@ -12521,8 +12033,6 @@ with pkgs;
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
 
-  whispers = with python3Packages; toPythonApplication whispers;
-
   # Should always be the version with the most features
   w3m-full = w3m;
 
@@ -12565,8 +12075,6 @@ with pkgs;
     stdenv = if stdenv.cc.isClang then gccStdenv else stdenv;
   };
 
-  webssh = with python3Packages; toPythonApplication webssh;
-
   wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
 
   weechat-unwrapped = callPackage ../applications/networking/irc/weechat {
@@ -12683,16 +12191,10 @@ with pkgs;
 
   xygrib = libsForQt5.callPackage ../applications/misc/xygrib { };
 
-  ydiff = with python3.pkgs; toPythonApplication ydiff;
-
   yokadi = python3Packages.callPackage ../applications/misc/yokadi { };
 
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
-  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
-
-  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
-
   youtube-music = callPackage ../applications/audio/youtube-music {
     pnpm = pnpm_10;
   };
@@ -12784,14 +12286,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  ledger-agent = with python3Packages; toPythonApplication ledger-agent;
-
-  napari = with python312Packages; toPythonApplication napari;
-
   nano-wallet = libsForQt5.callPackage ../applications/blockchains/nano-wallet { };
 
-  pycoin = with python3Packages; toPythonApplication pycoin;
-
   inherit (callPackages ../applications/blockchains/teos { })
     teos
     teos-watchtower-plugin
@@ -12808,18 +12304,8 @@ with pkgs;
     stdenv = llvmPackages.stdenv;
   };
 
-  beancount = with python3.pkgs; toPythonApplication beancount;
-
-  beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
-
-  beancount-black = with python3.pkgs; toPythonApplication beancount-black;
-
-  beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
-
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
-  beanquery = with python3.pkgs; toPythonApplication beanquery;
-
   bench =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
     (
@@ -13120,8 +12606,6 @@ with pkgs;
 
   steamback = python3.pkgs.callPackage ../tools/games/steamback { };
 
-  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
-
   stuntrally = callPackage ../games/stuntrally { boost = boost183; };
 
   the-powder-toy = callPackage ../by-name/th/the-powder-toy/package.nix {
@@ -13309,8 +12793,6 @@ with pkgs;
 
   libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
 
-  molbar = with python3Packages; toPythonApplication molbar;
-
   nwchem = callPackage ../applications/science/chemistry/nwchem {
     blas = blas-ilp64;
     lapack = lapack-ilp64;
@@ -13319,8 +12801,6 @@ with pkgs;
 
   autodock-vina = callPackage ../applications/science/chemistry/autodock-vina { };
 
-  pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
-
   quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
     hdf5 = hdf5-fortran;
   };
@@ -13339,10 +12819,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  deepdiff = with python3Packages; toPythonApplication deepdiff;
-
-  deep-translator = with python3Packages; toPythonApplication deep-translator;
-
   hh-suite = callPackage ../applications/science/biology/hh-suite {
     inherit (llvmPackages) openmp;
   };
@@ -13364,8 +12840,6 @@ with pkgs;
 
   ### SCIENCE/MACHINE LEARNING
 
-  streamlit = with python3Packages; toPythonApplication streamlit;
-
   ### SCIENCE/MATH
 
   blas-ilp64 = blas.override { isILP64 = true; };
@@ -13376,8 +12850,6 @@ with pkgs;
 
   liblapack = lapack-reference;
 
-  notus-scanner = with python3Packages; toPythonApplication notus-scanner;
-
   openblas = callPackage ../development/libraries/science/math/openblas {
     inherit (llvmPackages) openmp;
   };
@@ -13756,8 +13228,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  spyder = with python3.pkgs; toPythonApplication spyder;
-
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip {
     python3 = python312; # fails to build otherwise
   };
@@ -13837,16 +13307,10 @@ with pkgs;
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
 
-  hjson = with python3Packages; toPythonApplication hjson;
-
   libjack2 = jack2.override { prefix = "lib"; };
 
   jack_autoconnect = jack-autoconnect;
 
-  j2cli = with python311Packages; toPythonApplication j2cli;
-
-  j2lint = with python3Packages; toPythonApplication j2lint;
-
   kmonad = haskellPackages.kmonad.bin;
 
   # In general we only want keep the last three minor versions around that
@@ -14026,8 +13490,6 @@ with pkgs;
   nix-info = callPackage ../tools/nix/info { };
   nix-info-tested = nix-info.override { doCheck = true; };
 
-  nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
-
   inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
     nix-prefetch-bzr
     nix-prefetch-cvs
@@ -14083,12 +13545,6 @@ with pkgs;
 
   pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
-  philipstv = with python3Packages; toPythonApplication philipstv;
-
-  pyupgrade = with python3Packages; toPythonApplication pyupgrade;
-
-  pwntools = with python3Packages; toPythonApplication pwntools;
-
   putty = callPackage ../applications/networking/remote/putty {
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
   };
@@ -14128,8 +13584,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  snscrape = with python3Packages; toPythonApplication snscrape;
-
   sourceAndTags = callPackage ../misc/source-and-tags {
     hasktags = haskellPackages.hasktags;
   };
@@ -14168,8 +13622,6 @@ with pkgs;
     ffmpeg = ffmpeg-full;
   };
 
-  py-wacz = with python3Packages; toPythonApplication wacz;
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
@@ -14232,8 +13684,6 @@ with pkgs;
     }
   );
 
-  yamale = with python3Packages; toPythonApplication yamale;
-
   zap-chip-gui = zap-chip.override { withGui = true; };
 
   myEnvFun = callPackage ../misc/my-env {
@@ -14271,8 +13721,6 @@ with pkgs;
 
   nitrokey-app2 = python3Packages.callPackage ../tools/security/nitrokey-app2 { };
 
-  hy = with python3Packages; toPythonApplication hy;
-
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { };
 
   vdr = callPackage ../applications/video/vdr { };
@@ -14298,10 +13746,6 @@ with pkgs;
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
 
-  diceware = with python3Packages; toPythonApplication diceware;
-
-  xml2rfc = with python3Packages; toPythonApplication xml2rfc;
-
   ape = callPackage ../applications/misc/ape { };
   attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
@@ -14347,16 +13791,10 @@ with pkgs;
     nanoizeNewlib = true;
   };
 
-  wfuzz = with python3Packages; toPythonApplication wfuzz;
-
-  sieveshell = with python3.pkgs; toPythonApplication managesieve;
-
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
   tidal-dl = python3Packages.callPackage ../tools/audio/tidal-dl { };
 
-  duden = python3Packages.toPythonApplication python3Packages.duden;
-
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
   dillo = callPackage ../by-name/di/dillo/package.nix {
