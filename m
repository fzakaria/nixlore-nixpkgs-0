From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Thu, 08 Oct 2026 16:53:24 +0000
Message-ID: <571789.c6064823977@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6064823977
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a bisect, I found that this is not related to the version `4.39.28` of authelia, but to the pnpm version update (commit 214068de1f050f96e947f508135eb67589d67185):
- For the following, I modified the `pnpmDepsHash` in `sources.nix` to make sure it re-downloaded the dependencies:
  - On the parent commit (cdf5e08ba2833ba11844afc22930783e6ba8ac81), when trying to build `authelia.web` (version `4.39.27`), it shows the hash `sha256-uX7+TtZSiVheK7JoZ3mhX2/vcddPezgQ0vY22NF7gNI=`
    - This is the one originally specified in `sources.nix`, which is correct
  - On commit 214068de1f050f96e947f508135eb67589d67185, when trying to build `authelia.web` (still on version `4.39.27`), it shows the hash `sha256-73/znAE0sF8M5Xs+89Qdl0He0q1bOixOAZYGOFUJFR8=`
    - This is a totally different hash!
