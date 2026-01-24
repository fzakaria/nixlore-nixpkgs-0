From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Sat, 24 Jan 2026 13:42:01 +0000
Message-ID: <474535.c3794645304@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3794645304
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm updating the yaak package (2025.6.1 → 2026.1.0) and hit this issue. The nodejs_22 workaround didn't help in this case. It still fails with `ENOTCACHED` on various packages (cross-spawn, uuid, etc.). The package uses npm workspaces extensively, which seems to trigger this.                                                                                
                                                                                                                           
Should I open the PR against staging/staging-next, or wait until this (#470517) lands in master?

Edit: `npmFlags = [ "--legacy-peer-deps" ];` also didn't work in this case.

Edit: also related to  #481866
