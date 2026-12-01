From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 10:49:45 +0000
Message-ID: <596021.rc4752949107@nixpkgs.nixlore.dev>
In-Reply-To: <596021.patch.0a6edc120f79@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev> <596021.patch.0a6edc120f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#discussion_r4752949107
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zim/package.nix b/pkgs/by-name/zi/zim/package.nix

```suggestion
  build-system = with python3Packages; [ setuptools ];
  
  # importing Gtk opens a display; the default quartz backend starts AppKit,
  # which aborts in the sandbox
  env.GDK_BACKEND = "broadway";
```
