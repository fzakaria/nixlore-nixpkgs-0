From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: use forced system jemalloc
Date: Fri, 30 Oct 2026 16:48:59 +0000
Message-ID: <580691.c6528270862@nixpkgs.nixlore.dev>
In-Reply-To: <580691@nixpkgs.nixlore.dev>
References: <580691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580691#issuecomment-6528270862
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we could just patch out ladspa requiring that feature, something like 

```nix
postPatch = ''
  substituteInPlace ladspa/Cargo.toml --replace-fail '"use-jemalloc",' ""
'';
```

But no strong opinions on that.
