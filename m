From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcp: 1.29.0 -> 2.1.1
Date: Sat, 05 Sep 2026 04:20:00 +0000
Message-ID: <556839.c5549299380@nixpkgs.nixlore.dev>
In-Reply-To: <556839@nixpkgs.nixlore.dev>
References: <556839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556839#issuecomment-5549299380
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up: fastmcp 3.4.7 pins `mcp<2.0`, so on its own this bump breaks `python3Packages.fastmcp` (runtime dependency check) and its dependents (`mcp-nixos`, `oterm`, `pdf-mcp`, `ha-mcp`, `pylitterbot`, `vulners`, the `music-assistant` fastmcp_server provider). I opened #560102 stacked on your three commits (unchanged, authorship preserved) with fastmcp 4.0.2, a new fastmcp-tasks package, mcp-nixos 3.1.0, and fixes for the dependents. Two `mcp` tests fail only on aarch64-darwin (`test_modern_post_with_deeply_nested_body_is_parse_error_not_a_crash`, `test_client_auto_mode_recovers_from_a_timed_out_probe_over_a_stream_loop`); both pass on x86_64-linux. Happy to rebase onto whatever lands here.
