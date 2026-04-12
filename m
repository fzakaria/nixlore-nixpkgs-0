From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 12 Apr 2026 13:30:17 +0000
Message-ID: <506152.c4231603741@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4231603741
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more find is that autoPatchelf doesn't work correctly for entire vendorDir, there's multiple jdks there and it decides to cross-link them (doesn't have preference for same-dir linking it seems). Running it per subdir works but is really slow due to fixed cost per invocation (order of 1-2sec, but there's 2.7k subdirs)
