From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Sun, 08 Feb 2026 10:22:30 +0000
Message-ID: <487363.c3866923542@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3866923542
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:
```
read_verilog -sv <<EOT
module top(input a, b, output y);
  assign y = a & b & a;
endmodule
EOT

hierarchy -top top
proc
flatten

# This converts Yosys internal $and cells into generic logic gates
# that ABC can actually see and optimize.
techmap

# Now run ABC
abc

# Finally, see if it reduced the logic
stat
```
