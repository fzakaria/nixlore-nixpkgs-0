From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: remove AnchorJS dependency
Date: Sun, 20 Sep 2026 12:47:58 +0000
Message-ID: <494150.c5749894583@nixpkgs.nixlore.dev>
In-Reply-To: <494150@nixpkgs.nixlore.dev>
References: <494150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494150#issuecomment-5749894583
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are currently failing because [`test_sidebar_depth_caps_the_tree`](https://github.com/NixOS/nixpkgs/blob/2ee98fc13329d947df501117574039537c795c8c/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py#L132) tests the sidebar nesting depth by asserting that a particular `href` does not occur anywhere in the generated HTML.

Previously, this worked because the anchor links next to headings were added at runtime by AnchorJS and therefore were not present in the static HTML inspected by the test. So the test should probably be changed to only check the sidebar.
