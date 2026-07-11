From: "alang76" <alang76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: juce::CURLSymbols::getLibcurlLock() segmentation fault during lazy libcurl dlopen
Date: Sat, 11 Jul 2026 08:44:15 +0000
Message-ID: <520218.c4944020089@nixpkgs.nixlore.dev>
In-Reply-To: <520218@nixpkgs.nixlore.dev>
References: <520218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520218#issuecomment-4944020089
X-GitHub-Login: alang76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround seems to work:

```
    nixpkgs.overlays = [(final: prev: {
	      vital = prev.vital.overrideAttrs (old: {
	        appendRunpaths = (old.appendRunpaths or []) ++ [
	          "${final.curl.out}/lib"
	          "${final.libjack2}/lib"
	        ];
	      });
```
