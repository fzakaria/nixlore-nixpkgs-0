From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Mon, 16 Feb 2026 13:28:25 +0000
Message-ID: <490992.c3908508714@nixpkgs.nixlore.dev>
In-Reply-To: <490992@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#issuecomment-3908508714
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, I might not have explained that in enough depth. The idea is instead of modifying the dependencies (they are not vendored by the project, but by the builder and vendorHash!), create a patch by checking out the source, running the required dependency update (`go get -u golang.org/x/tools@latest`) and creating a patch from the resulting change. So the patch should update go.mod/go.sum, not the vendored dependencies. Also, please open that as a PR upstream and fetch the patch via fetchpatch.
