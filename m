From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Wed, 14 Jan 2026 22:11:18 +0000
Message-ID: <479022.c3751939577@nixpkgs.nixlore.dev>
In-Reply-To: <479022@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#issuecomment-3751939577
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found the root causes. Number 1, the log on startup, is [this](https://github.com/golang/go/issues/76700), or [this](https://github.com/golang/go/issues/75505) issue which has been fixed upstream in [this](https://github.com/golang/tools/commit/03cb4551c662c0e078502fe5f317ca4114b89cd8) commit, so it should not be a problem for much longer.

Good find!
 
> The tempdir issue also has been noted upstream [here](https://github.com/google/go-cloud/issues/3294) with a resolution of basically wontfix/cantfix. Their proposed solution upstream is either using `no_temp_dir` option as documented [here](https://pkg.go.dev/gocloud.dev/blob/fileblob#URLOpener) or using `TMPDIR` as you're doing.

:+1: 

> I'll hopefully have time on the weekend to post another PR and test that things work as I think they should, maybe even add a test case so this does not happen again.

:+1:

> Until then feel free to merge, so it's at least fixed for now.

Ok, will do, thanks.
