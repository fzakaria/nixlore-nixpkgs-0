From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: 4.10.1 -> 4.13.1
Date: Thu, 05 Mar 2026 04:50:51 +0000
Message-ID: <496625.c4002175972@nixpkgs.nixlore.dev>
In-Reply-To: <496625@nixpkgs.nixlore.dev>
References: <496625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496625#issuecomment-4002175972
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have dogfooded it in `aarch64-darwin`. It works great:
```bash
$ nix shell github:nagy/nixpkgs/kubebuilder#kubebuilder

[kubebuilder] $ kubebuilder version
KubeBuilder:          v4.13.0
Kubernetes:           1.35.0
Git Commit:           unknown
Build Date:           unknown
Go OS/Arch:           darwin/arm64
```
The initialization and the API generation also works.
```bash
[kubebuilder] $ kubebuilder init --domain domain.tld --repo github.com/a/b
INFO Writing kustomize manifests for you to edit...
INFO Writing scaffold for you to edit...
INFO Get controller runtime
<omitted>
Next: define a resource with:
$ kubebuilder create api
```
```bash
[kubebuilder] $ ❯ kubebuilder create api --group ... --version v1 --kind ...
INFO Create Resource [y/n]
y
INFO Create Controller [y/n]
y
INFO Writing kustomize manifests for you to edit...
INFO Writing scaffold for you to edit...
INFO api/v1/blah_types.go
INFO api/v1/groupversion_info.go
INFO internal/controller/suite_test.go
INFO internal/controller/blah_controller.go
INFO internal/controller/blah_controller_test.go
INFO Update dependencies
INFO Running make
```
Thanks for your help! ❤️
