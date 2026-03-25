From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3-25
Date: Wed, 25 Mar 2026 03:14:42 +0000
Message-ID: <502073.c4122837639@nixpkgs.nixlore.dev>
In-Reply-To: <502073@nixpkgs.nixlore.dev>
References: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073#issuecomment-4122837639
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks unrelated? The issue isn't a parsing error, but the compiler warning that is emitted because `ParseFromString` returns a bool representing whether or not the parsing was successful. The package is built to turn warnings into errors so the build will not succeed. The code as-is assumes that the parsing will be successful, and if it isn't it will fail down the line with another exception.
