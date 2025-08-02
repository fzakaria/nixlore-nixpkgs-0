From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 02 Aug 2025 23:12:50 +0000
Message-ID: <428442.c3146841600@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3146841600
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to build tailscale while rebuilding my `aarch64-darwin` system:
```
tailscale> ok   tailscale.com/net/netcheck      6.797s
tailscale> ?    tailscale.com/net/neterror      [no test files]
tailscale> ok   tailscale.com/net/netmon        0.219s
tailscale> --- FAIL: TestGetInterfaceIndex (0.00s)
tailscale>     --- FAIL: TestGetInterfaceIndex/invalid (0.00s)
tailscale>         netns_darwin.go:96: [unexpected] netns: error parsing address "!!!!!": ParseAddr("!!!!!"): unable to parse IP
tailscale>         netns_darwin_test.go:40: got unexpected error: no gateway index found
tailscale>     --- FAIL: TestGetInterfaceIndex/NoTailscale (0.00s)
tailscale>         netns_darwin_test.go:68: no gateway index found
tailscale> FAIL
tailscale> FAIL tailscale.com/net/netns 0.198s
tailscale> FAIL
error: builder for '/nix/store/95nrvyc4nn5zcfh8jdzzd1wza4c7z792-tailscale-1.86.2.drv' failed with exit code 1;
       last 25 log lines:
       > ok    tailscale.com/net/captivedetection      9.363s
       > ok      tailscale.com/net/connstats     0.203s
       > ok      tailscale.com/net/dns   0.243s
       > ok      tailscale.com/net/dns/publicdns 0.177s
       > ok      tailscale.com/net/dns/recursive 0.200s
       > ok      tailscale.com/net/dns/resolvconffile    0.173s
       > ok      tailscale.com/net/dns/resolver  0.257s
       > ok      tailscale.com/net/dnscache      0.188s
       > ok      tailscale.com/net/dnsfallback   0.225s
       > ok      tailscale.com/net/flowtrack     0.183s
       > ok      tailscale.com/net/ipset 0.185s
       > ok      tailscale.com/net/ktimeout      0.173s
       > ok      tailscale.com/net/memnet        0.513s
       > ok      tailscale.com/net/netcheck      6.797s
       > ?       tailscale.com/net/neterror      [no test files]
       > ok     tailscale.com/net/netmon        0.219s
       > --- FAIL: TestGetInterfaceIndex (0.00s)
       >     --- FAIL: TestGetInterfaceIndex/invalid (0.00s)
       >         netns_darwin.go:96: [unexpected] netns: error parsing address "!!!!!": ParseAddr("!!!!!"): unable to parse IP
       >         netns_darwin_test.go:40: got unexpected error: no gateway index found
       >     --- FAIL: TestGetInterfaceIndex/NoTailscale (0.00s)
       >         netns_darwin_test.go:68: no gateway index found
       > FAIL
       > FAIL        tailscale.com/net/netns 0.198s
       > FAIL
       For full logs, run 'nix log /nix/store/95nrvyc4nn5zcfh8jdzzd1wza4c7z792-tailscale-1.86.2.drv'.
error: 1 dependencies of derivation '/nix/store/c9wwn4n0k6vh4k8s7l5d9z6ghmhhfzw9-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hv5hfq5jbpjwi90y86dimm8z0xfaywgk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/10a2b8jriz6gj94qd05qyyzjqs8pa4pz-com.tailscale.tailscaled.plist.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rc2bq39yvs20blqzj5x2gmdd023av3sj-launchd.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b27dhvwigvyflwfalafadb2vhzv2jw44-darwin-system-25.05.536f951.drv' failed to build
```
Full log:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vg5fkmgc6plf6wx7k2qswyn8ysq36m06-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/derper
Building subPackage ./cmd/derpprobe
Building subPackage ./cmd/tailscaled
Building subPackage ./cmd/tsidp
Building subPackage ./cmd/get-authkey
buildPhase completed in 1 minutes 13 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	tailscale.com	0.291s
ok  	tailscale.com/appc	0.336s
?   	tailscale.com/appc/appctest	[no test files]
ok  	tailscale.com/atomicfile	0.368s
ok  	tailscale.com/chirp	0.700s
ok  	tailscale.com/client/local	0.449s
ok  	tailscale.com/client/tailscale	0.217s
ok  	tailscale.com/client/web	0.283s
ok  	tailscale.com/clientupdate	0.260s
ok  	tailscale.com/clientupdate/distsign	0.335s
ok  	tailscale.com/cmd/cloner	0.183s
# tailscale.com/cmd/containerboot
package tailscale.com/cmd/containerboot: build constraints exclude all Go files in /nix/var/nix/builds/nix-build-tailscale-1.86.2.drv-0/b/source/cmd/containerboot
FAIL	tailscale.com/cmd/containerboot [setup failed]
FAIL
ok  	tailscale.com/cmd/derper	0.659s
ok  	tailscale.com/cmd/gitops-pusher	0.223s
ok  	tailscale.com/cmd/k8s-nameserver	0.363s
ok  	tailscale.com/cmd/k8s-operator	0.981s
ok  	tailscale.com/cmd/k8s-operator/e2e	0.559s
ok  	tailscale.com/cmd/k8s-operator/generate	0.186s [no tests to run]
ok  	tailscale.com/cmd/k8s-proxy/internal/config	0.505s
ok  	tailscale.com/cmd/nardump	0.188s
ok  	tailscale.com/cmd/natc	0.328s
ok  	tailscale.com/cmd/natc/ippool	0.314s
ok  	tailscale.com/cmd/proxy-to-grafana	0.299s
ok  	tailscale.com/cmd/sniproxy	2.519s
?   	tailscale.com/cmd/speedtest	[no test files]
ok  	tailscale.com/cmd/tailscale	0.506s
ok  	tailscale.com/cmd/tailscale/cli	1.148s
ok  	tailscale.com/cmd/tailscale/cli/ffcomplete/internal	0.214s
ok  	tailscale.com/cmd/tailscaled	1.392s
ok  	tailscale.com/cmd/testwrapper	3.063s
ok  	tailscale.com/cmd/testwrapper/flakytest	0.185s
ok  	tailscale.com/cmd/tsidp	0.612s
ok  	tailscale.com/cmd/viewer	0.210s
ok  	tailscale.com/control/controlbase	0.487s
ok  	tailscale.com/control/controlclient	0.558s
ok  	tailscale.com/control/controlhttp	0.352s
ok  	tailscale.com/control/controlknobs	0.190s
ok  	tailscale.com/derp	0.687s
ok  	tailscale.com/derp/derphttp	0.504s
?   	tailscale.com/derp/xdp	[no test files]
ok  	tailscale.com/disco	0.220s
ok  	tailscale.com/doctor	0.208s
ok  	tailscale.com/doctor/permissions	0.191s
ok  	tailscale.com/drive	0.200s
ok  	tailscale.com/drive/driveimpl	7.363s
ok  	tailscale.com/drive/driveimpl/compositedav	0.761s
ok  	tailscale.com/drive/driveimpl/dirfs	0.259s
ok  	tailscale.com/drive/driveimpl/shared	0.202s
?   	tailscale.com/envknob	[no test files]
ok  	tailscale.com/envknob/logknob	0.189s
ok  	tailscale.com/feature/relayserver	0.229s
ok  	tailscale.com/feature/taildrop	0.420s
ok  	tailscale.com/feature/tpm	0.281s
ok  	tailscale.com/health	1.231s
ok  	tailscale.com/hostinfo	0.204s
ok  	tailscale.com/ipn	0.342s
ok  	tailscale.com/ipn/auditlog	0.286s
ok  	tailscale.com/ipn/ipnlocal	10.669s
ok  	tailscale.com/ipn/ipnserver	0.428s
ok  	tailscale.com/ipn/lapitest	0.283s
ok  	tailscale.com/ipn/localapi	0.293s
ok  	tailscale.com/ipn/store	0.228s
# tailscale.com/ipn/store/awsstore
package tailscale.com/ipn/store/awsstore: build constraints exclude all Go files in /nix/var/nix/builds/nix-build-tailscale-1.86.2.drv-0/b/source/ipn/store/awsstore
FAIL	tailscale.com/ipn/store/awsstore [setup failed]
FAIL
ok  	tailscale.com/ipn/store/kubestore	0.247s
ok  	tailscale.com/jsondb	0.199s
ok  	tailscale.com/k8s-operator	0.249s
ok  	tailscale.com/k8s-operator/api-proxy	0.382s
ok  	tailscale.com/k8s-operator/sessionrecording	0.318s
ok  	tailscale.com/k8s-operator/sessionrecording/spdy	0.293s
ok  	tailscale.com/k8s-operator/sessionrecording/ws	0.366s
ok  	tailscale.com/kube/certs	0.223s
ok  	tailscale.com/kube/egressservices	0.192s
ok  	tailscale.com/kube/k8s-proxy/conf	0.206s
ok  	tailscale.com/kube/kubeclient	0.214s
ok  	tailscale.com/kube/kubetypes	0.178s
ok  	tailscale.com/kube/state	0.222s
ok  	tailscale.com/log/filelogger	0.192s
ok  	tailscale.com/log/sockstatlog	0.226s
ok  	tailscale.com/logpolicy	0.243s
ok  	tailscale.com/logtail	0.218s
ok  	tailscale.com/logtail/filch	0.185s
ok  	tailscale.com/maths	0.179s
ok  	tailscale.com/metrics	0.189s
ok  	tailscale.com/net/art	0.727s
ok  	tailscale.com/net/bakedroots	0.181s
ok  	tailscale.com/net/captivedetection	9.363s
ok  	tailscale.com/net/connstats	0.203s
ok  	tailscale.com/net/dns	0.243s
ok  	tailscale.com/net/dns/publicdns	0.177s
ok  	tailscale.com/net/dns/recursive	0.200s
ok  	tailscale.com/net/dns/resolvconffile	0.173s
ok  	tailscale.com/net/dns/resolver	0.257s
ok  	tailscale.com/net/dnscache	0.188s
ok  	tailscale.com/net/dnsfallback	0.225s
ok  	tailscale.com/net/flowtrack	0.183s
ok  	tailscale.com/net/ipset	0.185s
ok  	tailscale.com/net/ktimeout	0.173s
ok  	tailscale.com/net/memnet	0.513s
ok  	tailscale.com/net/netcheck	6.797s
?   	tailscale.com/net/neterror	[no test files]
ok  	tailscale.com/net/netmon	0.219s
--- FAIL: TestGetInterfaceIndex (0.00s)
    --- FAIL: TestGetInterfaceIndex/invalid (0.00s)
        netns_darwin.go:96: [unexpected] netns: error parsing address "!!!!!": ParseAddr("!!!!!"): unable to parse IP
        netns_darwin_test.go:40: got unexpected error: no gateway index found
    --- FAIL: TestGetInterfaceIndex/NoTailscale (0.00s)
        netns_darwin_test.go:68: no gateway index found
FAIL
FAIL	tailscale.com/net/netns	0.198s
FAIL
```
