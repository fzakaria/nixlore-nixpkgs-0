From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Mon, 12 Jan 2026 19:47:49 +0000
Message-ID: <479234.c3740225421@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234#issuecomment-3740225421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See ##330753 for the last time a similar thing was attempted by @eclairevoyant. 

Declaring previously-undeclared options broke the `config.foo or default` fallback pattern used throughout nixpkgs because declared options always exist (even if unset), preventing the `or` operator from using its default value.

Can you read through that PR and make sure you're not falling into the same trap?
