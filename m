From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 4.13.1 -> 4.14.0
Date: Sun, 10 May 2026 04:57:53 +0000
Message-ID: <515055.c4414473865@nixpkgs.nixlore.dev>
In-Reply-To: <515055@nixpkgs.nixlore.dev>
References: <515055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515055#issuecomment-4414473865
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nagy @Hythera, I am wondering if you could please take a moment to review this PR? It seems that @cmars hasn't reviewed a similar PR since https://github.com/NixOS/nixpkgs/pull/496625. Thank you!

For others need `kubebuilder@4.14.0`:

```
$ nix shell github:r-ryantm/nixpkgs/auto-update/kubebuilder#kubebuilder
```

Tests passed:

```
$ kubebuilder version
KubeBuilder:          v4.14.0
Kubernetes:           1.35.0
Git Commit:           unknown
Build Date:           unknown
Go OS/Arch:           darwin/arm64

$ kubebuilder init --domain domain.tld --repo github.com/a/b
INFO Writing kustomize manifests for you to edit...
INFO Writing scaffold for you to edit...
INFO Get controller runtime

[...]

Next: define a resource with:
$ kubebuilder create api

$ kubebuilder create api --group ship --version v1beta1 --kind Frigate
INFO Create Resource [y/n]
y
INFO Create Controller [y/n]
y
INFO Writing kustomize manifests for you to edit...
INFO Writing scaffold for you to edit...
INFO api/v1beta1/frigate_types.go
INFO api/v1beta1/groupversion_info.go
INFO internal/controller/suite_test.go
INFO internal/controller/frigate_controller.go
INFO internal/controller/frigate_controller_test.go
INFO Update dependencies
INFO Running make
mkdir -p "/tmp/test/bin"
Downloading sigs.k8s.io/controller-tools/cmd/controller-gen@v0.20.1
go: downloading sigs.k8s.io/controller-tools v0.20.1
go: downloading github.com/gobuffalo/flect v1.0.3
go: downloading k8s.io/code-generator v0.35.0
go: downloading k8s.io/gengo/v2 v2.0.0-20250922181213-ec3ebc5fd46b
go: downloading sigs.k8s.io/structured-merge-diff/v6 v6.3.0
"/tmp/test/bin/controller-gen" object:headerFile="hack/boilerplate.go.txt",year=2026 paths="./..."
Next: implement your new API and generate the manifests (e.g. CRDs,CRs) with:
$ make manifests
```
