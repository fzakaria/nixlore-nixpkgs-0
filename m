From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failures: many packages' src attribute have changed resulting in a mismatched hash
Date: Wed, 17 Dec 2025 00:08:27 +0000
Message-ID: <471498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471498
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

363408f72e48ac11bad96f704929046e83fa6cb2

### Steps to reproduce

On commit 363408f72e48ac11bad96f704929046e83fa6cb2 try to build the src attribute of each of `legacyPackages.x86_64-linux.$PKGNAME` where PKGNAME is one of the following:

above
aescrypt
aeron-cpp
airbuddy
alephone-rubicon-x
aliyun-cli
ankama-launcher
artisan
atheme
bfr
bicgl
bibtex2html
bigloo
blackfire
c3-lsp
calyx-vpn
clickhouse-backup
cpufrequtils
crackql
crun
cryptoverif
cvise
daed
daisydisk
datalad
dclock
detect-secrets
distrho-ports
dmenu-rs
dmenu-rs-enable-plugins
domoticz
doona
dte
dtv-scan-tables
ecm
egg2nix
ekrhyper
embree
eventstore
f2c
f3d
f3d_egl
fasmg
fedigroups
fetchmail_7
flyctl
frotz
gdscript-formatter
geda
geteltorito
getxbook
ghdl
ghdl-gcc
ghdl-llvm
ghdl-mcode
glock
goku
hamrs-pro
icdiff
icesl
imagej
imager
ip2location
kdash
kyverno-chainsaw
labelife-label-printer
last
libf2c
libv3270
libxc
line-awesome
magic-vlsi
ltspice
mblock-mlink
medusa
meteor
migrate
min-ed-launcher
miniball
mlx42
morf
mpir
mrtrix
n8n
navicat-premium
oklch-color-picker
okta-aws-cli
omxplayer
openllm
opentelemetry-collector
opentelemetry-collector-contrib
outfieldr
pew
phonetisaurus
plasticscm-theme
plasticscm-client-core-unwrapped
plasticscm-client-gui-unwrapped
ppl
pragtical
projecteur
protoc-gen-twirp_typescript
public-inbox
pulsarctl
pw3270
pyocd
qgo
qmediathekview
qtbitcointrader
racer
randoop
rastertoezpl
ratslap
riseup-vpn
rt-tests
s9fes
sfrotz
soundsource
sqlar
starpls
starboard
stella
sundtek
svtplay-dl
testkube
theme-jade1
tlaplus18
u-root
u-root-cmds
unigine-heaven
unigine-valley
vcs
vlan
vunnel
wamrc
warpd
wmctrl
xcd
xqilla
xskat
ycmd
yeswiki

the build will end up with a mismatched hash.


In total (AFAICT) there are 141 such packages I'm listing here. There's a similar hash mismatch for about ~50 python3Packages which I made a PR for [here](https://github.com/NixOS/nixpkgs/pull/471221). I spammed commits to fix the immediate errors, and like @RossSmyth explained to me in that thread, [this is maybe not the best approach b/c it's not clear why the hashes mismatch](https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3661702136). I'm not sure what a good approach forward on this is, so I'm opening this issue to discuss.

### Can Hydra reproduce this build failure?

I am not very experienced with hydra. I am not exactly sure how to tell if hydra is rebuilding using a non-cached src or not. I suspect it's not, because I see success doing spot checks like [here](https://hydra.nixos.org/search?query=above)

### Link to Hydra build job

_No response_

### Relevant log output




### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/306cna3g7v9vwans809glwlw47qxa9d2-source`

though I've repro-ed some of these mismatches on both linux and darwin

### Notify maintainers

I'm reluctant to mass ping maintainers. But, let me know if that makes sense, and I will do so.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471498
