From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: enable strictDeps, enable structuredAttrs, clean up
Date: Fri, 14 Aug 2026 13:23:45 +0000
Message-ID: <551857.c5293799289@nixpkgs.nixlore.dev>
In-Reply-To: <551857@nixpkgs.nixlore.dev>
References: <551857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551857#issuecomment-5293799289
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, something weird is going on here:

```
# Before
$ nix store make-content-addressed ./libuv-before/
rewrote '/nix/store/6z8vyy00hp4gr9c82jlzgyfqkp8fgjvf-libuv-1.52.1' to '/nix/store/6dr3byjixj47426fqhxny4z7z7hysm7n-libuv-1.52.1'
# Only strictDeps
$ nix store make-content-addressed ./libuv-mid/
rewrote '/nix/store/jcssjhml9gbl8rrn1yabx6m96hc8hnpc-libuv-1.52.1' to '/nix/store/3rzicy3kcn5bqbjr3wwgcxzklczhvkl5-libuv-1.52.1'
# Both commits
$ nix store make-content-addressed ./libuv-after/
rewrote '/nix/store/941ysly431n4x5g9hvf3l8srpp48y6wv-libuv-1.52.1' to '/nix/store/7qfvq3ziri05kvdckslcm1dgxxy48441-libuv-1.52.1'
```

I don't see anything suspicious in the logs or their diff. I'll try to look into it some more.
