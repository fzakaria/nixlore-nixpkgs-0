From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotools: collision with gopls with modernize
Date: Sat, 18 Apr 2026 10:00:30 +0000
Message-ID: <509480.c4273394007@nixpkgs.nixlore.dev>
In-Reply-To: <509480@nixpkgs.nixlore.dev>
References: <509480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509480#issuecomment-4273394007
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the gopls modernize command is deprecated (https://github.com/golang/tools/blame/ba7a50e3028f363934af7f0e98c6bf2b8f2d3b4b/gopls/internal/analysis/modernize/cmd/modernize/main.go#L10-L13), and uses the same code as the gotools one, https://github.com/golang/go/issues/75266 related (looks like this broke now because https://github.com/NixOS/nixpkgs/pull/508985 upgraded to a version of gotools with modernize moved into it).

>  We could move modernize to a separate output but gopls probably may require its exact version but I would risk that.

Does gopls invoke modernize from $PATH, or use LSP to instruct an IDE to invoke modernize from $PATH, or something along those lines? If it does, that seems problematic if they're that tightly coupled (because the modernize on $PATH may not be the one gopls wants). Seems like ideally gopls would invoke modernize by full path, meaning it wouldn't need to be in bin/(?)

(I can find code in gopls using modernize as a library (https://github.com/golang/tools/blob/ba7a50e3028f363934af7f0e98c6bf2b8f2d3b4b/gopls/internal/settings/analysis.go#L34), not immediately spotting a codepath running it as a subprocess, but I may well have missed it, not familiar with either the tool or the code...)
