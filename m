From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube: kvm2 driver does not work
Date: Thu, 18 Jun 2026 12:25:28 +0000
Message-ID: <532961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532961
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Trying to start minikube fails:

```console
$ nix shell github:nixos/nixpkgs/nixos-26.05#minikube
...
$ minikube start --cpus=2 --memory=7900 --disk-size=100g -d kvm
😄  minikube v1.38.1 on Nixos 26.05
    ▪ MINIKUBE_WANTUPDATENOTIFICATION=false
✨  Using the kvm2 driver based on existing profile
👍  Starting "minikube" primary control-plane node in "minikube" cluster
🤷  kvm2 "minikube" VM is missing, will recreate.
🔥  Creating kvm2 VM (CPUs=2, Memory=7900MB, Disk=102400MB) ...
🤦  StartHost failed, but will try again: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
🤷  kvm2 "minikube" VM is missing, will recreate.
🔥  Creating kvm2 VM (CPUs=2, Memory=7900MB, Disk=102400MB) ...
😿  Failed to start kvm2 VM. Running "minikube delete" may fix it: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')

❌  Exiting due to GUEST_PROVISION: error provisioning guest: Failed to start host: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
```

Apparently this happens because minikube cannot load libvirt.so.0 dynamically. 

Workaround:
```console
$ export LD_LIBRARY_PATH=/nix/store/khdp7lwgghq16fdakyyins126l12srh2-libvirt-12.2.0/lib
$  minikube start --cpus=2 --memory=7900 --disk-size=100g -d kvm
😄  minikube v1.38.1 on Nixos 26.05
    ▪ MINIKUBE_WANTUPDATENOTIFICATION=false
✨  Using the kvm2 driver based on existing profile
👍  Starting "minikube" primary control-plane node in "minikube" cluster
🏃  Updating the running kvm2 "minikube" VM ...
🐳  Preparing Kubernetes v1.35.1 on Docker 28.5.2 ...
🔗  Configuring bridge CNI (Container Networking Interface) ...
🔎  Verifying Kubernetes components...
    ▪ Using image gcr.io/k8s-minikube/storage-provisioner:v5
    ▪ Using image docker.io/kubernetesui/metrics-scraper:v1.0.8
    ▪ Using image docker.io/kubernetesui/dashboard:v2.7.0
💡  Some dashboard features require the metrics-server addon. To enable all features please run:

        minikube addons enable metrics-server

🌟  Enabled addons: default-storageclass, storage-provisioner, dashboard
💡  kubectl not found. If you need it, try: 'minikube kubectl -- get pods -A'
🏄  Done! kubectl is now configured to use "minikube" cluster and "default" namespace by default
```


### Steps to reproduce

* set `virtualization.libvirtd.enable = true`
* make minikube available in your shell
* try to start minikube (`minikube start --cpus=2 --memory=7900 --disk-size=100g -d kvm`)


### Expected behaviour

It should successfully start a minikube cluster.

### Screenshots

_No response_

### Relevant log output

```console
I0618 13:56:47.767226   56302 out.go:179] 🤷  kvm2 "minikube" VM is missing, will recreate.
I0618 13:56:47.769219   56302 delete.go:124] DEMOLISHING minikube ...
I0618 13:56:47.769225   56302 machine.go:159] backing up vm config to /var/lib/minikube/backup: [/etc/cni /etc/kubernetes]
I0618 13:56:47.769276   56302 ssh_runner.go:194] Run: sudo mkdir -p /var/lib/minikube/backup
I0618 13:56:47.769305   56302 retry.go:85] will retry after 200ms: new client: new client: Error creating new ssh host from driver: Error getting ssh host name for driver: getting domain s
tate: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
W0618 13:56:49.130807   56302 stop.go:55] failed to complete vm config backup (will continue): create dir: NewSession: new client: new client: Error creating new ssh host from driver: Erro
r getting ssh host name for driver: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed
 to open libvirt.so.0')
I0618 13:56:49.130843   56302 main.go:144] libmachine: Stopping "minikube"...
I0618 13:56:49.130853   56302 main.go:144] libmachine: Error getting machine state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1,
 Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:49.130855   56302 main.go:144] libmachine: stopping domain...
I0618 13:56:49.130858   56302 stop.go:66] stop err: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0,
 Message='Failed to open libvirt.so.0')
I0618 13:56:49.130861   56302 delete.go:128] stophost failed (probably ok): Temporary Error: stop: getting domain state: getting domain: failed opening libvirt connection: failed connectin
g to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:49.131044   56302 delete.go:82] Unable to get host status for minikube, assuming it has already been deleted: state: getting domain: failed opening libvirt connection: failed c
onnecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:49.131047   56302 main.go:144] libmachine: removing KVM machine...
W0618 13:56:49.131053   56302 delete.go:106] remove failed, will retry: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed t
o open libvirt.so.0')
I0618 13:56:50.131838   56302 main.go:144] libmachine: removing KVM machine...
W0618 13:56:50.131872   56302 delete.go:137] delete failed (probably ok) host remove retry: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:50.131875   56302 fix.go:123] Sleeping 1 second for extra luck!
I0618 13:56:51.131925   56302 start.go:124] createHost starting for "" (driver="kvm2")
I0618 13:56:51.141328   56302 out.go:252] 🔥  Creating kvm2 VM (CPUs=2, Memory=7900MB, Disk=102400MB) ...
I0618 13:56:51.141422   56302 start.go:158] libmachine.API.Create for "minikube" (driver="kvm2")
I0618 13:56:51.141440   56302 client.go:173] LocalClient.Create starting
I0618 13:56:51.141516   56302 main.go:144] libmachine: Reading certificate data from /home/claudio/.minikube/certs/ca.pem
I0618 13:56:51.141539   56302 main.go:144] libmachine: Decoding PEM data...
I0618 13:56:51.141551   56302 main.go:144] libmachine: Parsing certificate...
I0618 13:56:51.141853   56302 main.go:144] libmachine: Reading certificate data from /home/claudio/.minikube/certs/cert.pem
I0618 13:56:51.141868   56302 main.go:144] libmachine: Decoding PEM data...
I0618 13:56:51.141878   56302 main.go:144] libmachine: Parsing certificate...
I0618 13:56:51.142092   56302 main.go:144] libmachine: creating domain...
I0618 13:56:51.142095   56302 main.go:144] libmachine: creating network...
I0618 13:56:51.142113   56302 client.go:176] duration metric: took 670.646µs to LocalClient.Create
I0618 13:56:53.142264   56302 start.go:127] duration metric: took 2.010306016s to createHost
I0618 13:56:53.142283   56302 fix.go:55] duration metric: took 5.376425046s for fixHost
I0618 13:56:53.142289   56302 start.go:82] releasing machines lock for "minikube", held for 5.37643773s
W0618 13:56:53.142306   56302 start.go:726] error starting host: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
W0618 13:56:53.142343   56302 out.go:285] 🤦  StartHost failed, but will try again: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:53.142365   56302 start.go:742] Will try again in 5 seconds ...
I0618 13:56:58.142510   56302 start.go:359] acquireMachinesLock for minikube: {Name:mk133ae8bce6441f51751f2ed70a5f0d93c002db Timeout:13m0s Delay:500ms}
I0618 13:56:58.142580   56302 start.go:363] duration metric: took 56.2µs to acquireMachinesLock for "minikube"
I0618 13:56:58.142595   56302 start.go:95] Skipping create...Using existing machine configuration
I0618 13:56:58.142599   56302 fix.go:53] fixHost starting:
I0618 13:56:58.142758   56302 fix.go:111] recreateIfNeeded on minikube: state= err=getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:58.142762   56302 fix.go:116] machineExists: false. err=machine does not exist
I0618 13:56:58.144844   56302 out.go:179] 🤷  kvm2 "minikube" VM is missing, will recreate.
I0618 13:56:58.146220   56302 delete.go:124] DEMOLISHING minikube ...
I0618 13:56:58.146224   56302 machine.go:159] backing up vm config to /var/lib/minikube/backup: [/etc/cni /etc/kubernetes]
I0618 13:56:58.146268   56302 ssh_runner.go:194] Run: sudo mkdir -p /var/lib/minikube/backup
I0618 13:56:58.146293   56302 retry.go:85] will retry after 200ms: new client: new client: Error creating new ssh host from driver: Error getting ssh host name for driver: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
W0618 13:56:59.600789   56302 stop.go:55] failed to complete vm config backup (will continue): create dir: NewSession: new client: new client: Error creating new ssh host from driver: Error getting ssh host name for driver: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:59.600803   56302 main.go:144] libmachine: Stopping "minikube"...
I0618 13:56:59.600811   56302 main.go:144] libmachine: Error getting machine state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:59.600813   56302 main.go:144] libmachine: stopping domain...
I0618 13:56:59.600817   56302 stop.go:66] stop err: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:59.600819   56302 delete.go:128] stophost failed (probably ok): Temporary Error: stop: getting domain state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:59.601046   56302 delete.go:82] Unable to get host status for minikube, assuming it has already been deleted: state: getting domain: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:56:59.601054   56302 main.go:144] libmachine: removing KVM machine...
W0618 13:56:59.601057   56302 delete.go:106] remove failed, will retry: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
I0618 13:57:00.602061   56302 main.go:144] libmachine: removing KVM machine...
W0618 13:57:00.602084   56302 delete.go:137] delete failed (probably ok) host remove retry: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')
```

### Additional context

previously: https://github.com/NixOS/nixpkgs/issues/34448

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-zen1, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-21.11.336182.a25df4c2b79"`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@vdemeester @AtkinsChang @Chili-Man

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532961
