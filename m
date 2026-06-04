From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Thu, 04 Jun 2026 15:45:46 +0000
Message-ID: <525720.c4623780992@nixpkgs.nixlore.dev>
In-Reply-To: <525720@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#issuecomment-4623780992
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank 
The wrapper script creates `is-packaged-app` in its own `$out`, not in the original package.  The script creates all directories in the original package, with regular files replaced with symbolic links to the original files (with special handling of some files and symbolic links).
