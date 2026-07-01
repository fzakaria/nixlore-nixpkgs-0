From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Wed, 01 Jul 2026 17:05:04 +0000
Message-ID: <537365.c4858088882@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4858088882
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On paper using LoadCredential= for those files would in fact be the best approach but you face the problem of $CREDENTIALS_DIRECTORY not being expanded by MAS when reading its config, leading to the file not being found. Specifying /run/credentials/... directly could work, but I think it's not very pretty, and as far as I know not recommended.
