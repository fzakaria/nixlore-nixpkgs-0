From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: 1.30.0 -> 1.30.1, nginxMainline: 1.29.7 -> 1.31.0
Date: Thu, 14 May 2026 06:32:21 +0000
Message-ID: <519893.c4448228858@nixpkgs.nixlore.dev>
In-Reply-To: <519893@nixpkgs.nixlore.dev>
References: <519893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519893#issuecomment-4448228858
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported to 25.11 or patches applied to 1.28.3?

```nix
        (pkgs.fetchpatch {
          # CVE-2026-42934
          url = "https://github.com/nginx/nginx/commit/696a7f1b9198d576e6a59c1655b746fbf06561cf.patch";
          hash = "sha256-/vjyEGysPv5VK4TZmk/gtIg9Zc5ogUXMwpBfBwe55Bc=";
        })
        (pkgs.fetchpatch {
          # CVE-2026-42945
          url = "https://github.com/nginx/nginx/commit/2046b45aa0c6e712c216b9075886f3f26e9b4ca9.patch";
          hash = "sha256-VK9CXgrCIqORsaRivTZBmkoLyQhbZ07ss6nAbLNvfJM=";
        })
        (pkgs.fetchpatch {
          # CVE-2026-40701
          url = "https://github.com/nginx/nginx/commit/71841dcedfdf46048ef5e25413fdf97a66957913.patch";
          hash = "sha256-FzNZpEwIj76r5dpqEP6TgpSc1ywcW7ZOEQpFpwI/YZw=";
        })
        (pkgs.fetchpatch {
          # CVE-2026-40460
          url = "https://github.com/nginx/nginx/commit/f37ec3e5d4f527e52ed5b25951ad8aa7d1ff6266.patch";
          hash = "sha256-++hYEzMUkl3mbBMaffR2LQTYMxOR/YziNkYCVyhw2Qg=";
        })
```

It works for me. This is incomplete, I did not include the two patches for CGI-related vulnerabilities.
