From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Mon, 27 Oct 2025 09:26:01 +0000
Message-ID: <456143.c3450276592@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3450276592
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use the official `services.kubernetes`:

    flake.nix
```nix
{
  description = "Test k8s";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            system.stateVersion = "25.11";

            environment = {
              defaultPackages = with nixpkgs.legacyPackages.x86_64-linux; [
                kubectl
              ];
            };
            networking.extraHosts = "10.0.0.15 nixos";
            services.kubernetes = {
              roles = ["master"];
              masterAddress = "nixos";
              apiserverAddress = "https://nixos:6443";
            };

            virtualisation.vmVariant = {
              # ssh using empty password as root
              services.openssh = {
                enable = true;
                settings = {
                  PermitRootLogin = "yes";
                  PasswordAuthentication = true;
                  PermitEmptyPasswords = "yes";
                  UsePAM = false;
                };
              };
              users.mutableUsers = false;
              users.users.root.hashedPassword = "";

              virtualisation = {
                memorySize = 4096;
                cores = 2;
                forwardPorts = [
                  { from = "host"; host.port = 22; guest.port = 22; }
                ];
              };
            };

          }
        ];
      };
    };
}
```
    flake.lock
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1761373498,
        "narHash": "sha256-Q/uhWNvd7V7k1H1ZPMy/vkx3F8C13ZcdrKjO7Jv7v0c=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
The build succeeds but:
```
# journalctl -u kubelet -f
Oct 27 09:23:43 nixos kubelet[1399]: E1027 09:23:43.537270    1399 reflector.go:205] "Failed to watch" err="failed to list *v1.CSIDriver: Get \"https://nixos:6443/apis/storage.k8s.io/v1/csidrivers?limit=500&resourceVersion=0\": dial tcp 127.0.0.2:6443: connect: connection refused" logger="UnhandledError" reflector="k8s.io/client-go/informers/factory.go:160" type="*v1.CSIDriver"
Oct 27 09:23:43 nixos kubelet[1399]: E1027 09:23:43.874625    1399 reflector.go:205] "Failed to watch" err="failed to list *v1.Node: Get \"https://nixos:6443/api/v1/nodes?fieldSelector=metadata.name%3Dnixos&limit=500&resourceVersion=0\": dial tcp 127.0.0.2:6443: connect: connection refused" logger="UnhandledError" reflector="k8s.io/client-go/informers/factory.go:160" type="*v1.Node"
Oct 27 09:23:49 nixos kubelet[1399]: I1027 09:23:49.042666    1399 transport.go:356] "Warning: unable to cancel request" roundTripperType="*otelhttp.Transport"
Oct 27 09:23:49 nixos kubelet[1399]: E1027 09:23:49.042736    1399 controller.go:145] "Failed to ensure lease exists, will retry" err="Get \"https://nixos:6443/apis/coordination.k8s.io/v1/namespaces/kube-node-lease/leases/nixos?timeout=10s\": context deadline exceeded" interval="7s"
Oct 27 09:23:49 nixos kubelet[1399]: E1027 09:23:49.518633    1399 eviction_manager.go:292] "Eviction manager: failed to get summary stats" err="failed to get node info: node \"nixos\" not found"
Oct 27 09:23:55 nixos kubelet[1399]: E1027 09:23:55.821368    1399 event.go:368] "Unable to write event (may retry after sleeping)" err="Post \"https://nixos:6443/api/v1/namespaces/default/events\": dial tcp 127.0.0.2:6443: connect: connection refused" event="&Event{ObjectMeta:{nixos.18724eb1b5879972  default    0 0001-01-01 00:00:00 +0000 UTC <nil> <nil> map[] map[] [] [] []},InvolvedObject:ObjectReference{Kind:Node,Namespace:,Name:nixos,UID:nixos,APIVersion:,ResourceVersion:,FieldPath:,},Reason:Starting,Message:Starting kubelet.,Source:EventSource{Component:kubelet,Host:nixos,},FirstTimestamp:2025-10-27 09:22:09.417025906 +0000 UTC m=+0.098172478,LastTimestamp:2025-10-27 09:22:09.417025906 +0000 UTC m=+0.098172478,Count:1,Type:Normal,EventTime:0001-01-01 00:00:00 +0000 UTC,Series:nil,Action:,Related:nil,ReportingController:kubelet,ReportingInstance:nixos,}"
Oct 27 09:23:59 nixos kubelet[1399]: E1027 09:23:59.519344    1399 eviction_manager.go:292] "Eviction manager: failed to get summary stats" err="failed to get node info: node \"nixos\" not found"
Oct 27 09:24:06 nixos kubelet[1399]: I1027 09:24:06.044705    1399 transport.go:356] "Warning: unable to cancel request" roundTripperType="*otelhttp.Transport"
Oct 27 09:24:06 nixos kubelet[1399]: E1027 09:24:06.044817    1399 controller.go:145] "Failed to ensure lease exists, will retry" err="Get \"https://nixos:6443/apis/coordination.k8s.io/v1/namespaces/kube-node-lease/leases/nixos?timeout=10s\": context deadline exceeded (Client.Timeout exceeded while awaiting headers)" interval="7s"
Oct 27 09:24:09 nixos kubelet[1399]: E1027 09:24:09.519432    1399 eviction_manager.go:292] "Eviction manager: failed to get summary stats" err="failed to get node info: node \"nixos\" not found"
Oct 27 09:24:11 nixos kubelet[1399]: E1027 09:24:11.022753    1399 kubelet_node_status.go:107] "Unable to register node with API server" err="Post \"https://nixos:6443/api/v1/nodes\": dial tcp 127.0.0.2:6443: connect: connection refused" node="nixos"
```
```
# journalctl -u kube-apiserver.service  -f
Oct 27 09:25:01 nixos systemd[1]: kube-apiserver.service: Main process exited, code=exited, status=1/FAILURE
Oct 27 09:25:01 nixos systemd[1]: kube-apiserver.service: Failed with result 'exit-code'.
Oct 27 09:25:06 nixos systemd[1]: kube-apiserver.service: Scheduled restart job, restart counter is at 34.
Oct 27 09:25:06 nixos systemd[1]: Started Kubernetes APIServer Service.
Oct 27 09:25:06 nixos kube-apiserver[1788]: I1027 09:25:06.424341    1788 options.go:263] external host was not specified, using 10.0.2.15
Oct 27 09:25:06 nixos kube-apiserver[1788]: I1027 09:25:06.426330    1788 server.go:150] Version: v1.34.1
Oct 27 09:25:06 nixos kube-apiserver[1788]: I1027 09:25:06.426363    1788 server.go:152] "Golang settings" GOGC="" GOMAXPROCS="" GOTRACEBACK=""
Oct 27 09:25:06 nixos kube-apiserver[1788]: E1027 09:25:06.426677    1788 run.go:72] "command failed" err="open /var/lib/kubernetes/secrets/kube-apiserver.pem: no such file or directory"
Oct 27 09:25:06 nixos systemd[1]: kube-apiserver.service: Main process exited, code=exited, status=1/FAILURE
Oct 27 09:25:06 nixos systemd[1]: kube-apiserver.service: Failed with result 'exit-code'.
Oct 27 09:25:11 nixos systemd[1]: kube-apiserver.service: Scheduled restart job, restart counter is at 35.
Oct 27 09:25:11 nixos systemd[1]: Started Kubernetes APIServer Service.
Oct 27 09:25:11 nixos kube-apiserver[1799]: I1027 09:25:11.668668    1799 options.go:263] external host was not specified, using 10.0.2.15
Oct 27 09:25:11 nixos kube-apiserver[1799]: I1027 09:25:11.670738    1799 server.go:150] Version: v1.34.1
Oct 27 09:25:11 nixos kube-apiserver[1799]: I1027 09:25:11.670761    1799 server.go:152] "Golang settings" GOGC="" GOMAXPROCS="" GOTRACEBACK=""
Oct 27 09:25:11 nixos kube-apiserver[1799]: E1027 09:25:11.671080    1799 run.go:72] "command failed" err="open /var/lib/kubernetes/secrets/kube-apiserver.pem: no such file or directory"
Oct 27 09:25:11 nixos systemd[1]: kube-apiserver.service: Main process exited, code=exited, status=1/FAILURE
Oct 27 09:25:11 nixos systemd[1]: kube-apiserver.service: Failed with result 'exit-code'.
```
