From: "envolution" <envolution@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widevine-cdm: x86 Google CDN returns 404
Date: Sun, 24 Aug 2025 10:00:23 +0000
Message-ID: <435671.c3217986542@nixpkgs.nixlore.dev>
In-Reply-To: <435671@nixpkgs.nixlore.dev>
References: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671#issuecomment-3217986542
X-GitHub-Login: envolution
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have found the same as I maintain the widevine package on arch AUR - I have been using https://dl.google.com/widevine-cdm/versions.txt to parse the available versions.

It seems 4.10.2891.0 was removed, but other versions remain - I'm not clear on why.  If it was a licensing issue they would probably have had to remove all versions  - and if it was a security related issue they would not provide 4.10.2891.0 in the current chrome stable (they do).  I think they had some kind of internal (perhaps ci) issue.

4.10.2830.0 still exists if you would like to use the official source, but this is a downgrade for existing installs

Edit:

Here's how to get 4.10.2891.0 from the chrome .deb:

wcurl https://dl.google.com/linux/deb/pool/main/g/google-chrome-stable/google-chrome-stable_139.0.7258.138-1_amd64.deb
ar x google-chrome-stable_139.0.7258.138-1_amd64.deb data.tar.xz
bsdtar -x --strip-components 4 -f data.tar.xz opt/google/chrome/WidevineCdm
