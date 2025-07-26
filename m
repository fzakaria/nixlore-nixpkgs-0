From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headlessDisplayHook: init
Date: Sat, 26 Jul 2025 09:28:35 +0000
Message-ID: <428552.c3121562348@nixpkgs.nixlore.dev>
In-Reply-To: <428552@nixpkgs.nixlore.dev>
References: <428552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428552#issuecomment-3121562348
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the XDG_ environment variables are relevant to this, neither is FONTCONFIG_FILE, and you need to clean up the Xvfb process after the tests are done if you want to run it like this. I'm 99% sure that the only thing actually relevant here is LD_LIBRARY_PATH, and if that's the case, it's a bug and we need to set rpath correctly wherever it's currently missing instead.
