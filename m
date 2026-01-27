From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Tue, 27 Jan 2026 12:23:39 +0000
Message-ID: <479140.c3804927663@nixpkgs.nixlore.dev>
In-Reply-To: <479140@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#issuecomment-3804927663
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's correct https://github.com/mrdev023/nixpkgs/blob/254150443f9b8b237ebc0075b37a5a9eb7ed26a8/pkgs/by-name/k0/k0s/package.nix#L33 ? or i need to add also the env variable in above ? I not use Makefile currently, it's okay ?.
> 
> Not using the Makefile is okay, of course. It mainly exists for all the code generation and executable-embedding stuff, and the Docker build isolation things. It's up to you to provide the [right ldflags](https://github.com/k0sproject/k0s/blob/v1.34.3+k0s.0/Makefile#L77-L109) and [go tags](https://github.com/k0sproject/k0s/blob/v1.34.3+k0s.0/Makefile#L71), then, and to keep this in sync with upstream. This is a bit tedious, but I guess most Nix packages are doing it that way.
> 
> This is the relevant go build command line that's generated when running `make DOCKER='' EMBEDDED_BINS_BUILDMODE=none BUILD_GO_LDFLAGS_EXTRA=''` on k0s v1.34.3+k0s.0 (I've stripped some uninteresting parts):
> 
> ```
> CGO_ENABLED=1 go build -tags=osusergo,noembedbins -buildvcs=false -trimpath -ldflags='-w -s -X github.com/k0sproject/k0s/pkg/build.Version=
> v1.34.3+k0s.0 -X github.com/k0sproject/k0s/pkg/build.RuncVersion=1.3.3 -X github.com/k0sproject/k0s/pkg/build.ContainerdVersion=1.7.30 -X github.com/k0sproject/k0s/pkg/build.KubernetesVersion=
> 1.34.3 -X github.com/k0sproject/k0s/pkg/build.KineVersion=0.14.6 -X github.com/k0sproject/k0s/pkg/build.EtcdVersion=3.6.7 -X github.com/k0sproject/k0s/pkg/build.KonnectivityVersion=0.33.0 -X "
> github.com/k0sproject/k0s/pkg/build.EulaNotice=" -X github.com/k0sproject/k0s/pkg/telemetry.segmentToken= -X k8s.io/component-base/version.gitVersion=v1.34.3 -X k8s.io/component-base/version.g
> itMajor=1 -X k8s.io/component-base/version.gitMinor=34 -X k8s.io/component-base/version.buildDate=2025-12-18T13:55:09Z -X k8s.io/component-base/version.gitCommit=not_available -X github.com/co
> ntainerd/containerd/version.Version=1.7.30 ' -o 'k0s' main.go
> ```
> 
> > Okay if i understand good, i need to add all packages manually from source and append this in buildInputs to add it on the path ?
> 
> Yeah, somehow get the executables, and stuff them into k0s's path (probably by wrapping it). Question is if you need to write your own derivations, or if you can somehow use the existing ones (and override them to pin the sources to the k0s versions, or sth like that).

Sorry for the late reply.
Maybe, i can extract this information with a script from this https://github.com/k0sproject/k0s/blob/main/embedded-bins/Makefile.variables
