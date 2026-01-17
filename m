From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 17 Jan 2026 21:59:43 +0000
Message-ID: <478575.c3764389860@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3764389860
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got rid of all rebuilds now except for `idea-oss` and `pycharm-oss`. I diffed their `drvAttrs` and the only difference is that `preferLocalBuild` is now `false` instead of being undefined. I think that's fine?

So we can now talk about changing `excludeDrvArgNames`. I'm not entirely sure which of these attributes it would actually make sense to be override-able...

Edit: On Darwin there are more rebuilds: `plugins` is no longer part of `drvAttrs`, it was always empty before and was unused.
