From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Tue, 17 Mar 2026 22:33:42 +0000
Message-ID: <500850.c4078394112@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4078394112
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm lost with a remaining issue here, so calling for some (incorrect group pinged, sorry!) help.
The package builds, but at startup crashes with:
```
dyld[29494]: Symbol not found: _iconv
  Referenced from: <BC1AA429-C103-3C34-B328-4B9CB6254891> /nix/store/i12b5gv28yf29xym1z00w5jmiafyv7gq-transmission-4.1.1/Applications/Transmission.app/Contents/MacOS/libintl.8.dylib
  Expected in:     <F26E4150-36D4-3931-B661-CD3465C3529D> /nix/store/i12b5gv28yf29xym1z00w5jmiafyv7gq-transmission-4.1.1/Applications/Transmission.app/Contents/MacOS/libiconv.2.dylib
[1]    29494 abort      ./result/Applications/Transmission.app/Contents/MacOS/Transmission
```
and fair - the symbol is actually not there:
```
nm -a /nix/store/i12b5gv28yf29xym1z00w5jmiafyv7gq-transmission-4.1.1/Applications/Transmission.app/Contents/MacOS/libiconv.2.dylib | grep _iconv
00000000000052a8 T _iconv_canonicalize
```
But how did it compile/link in the first place? What magic am I missing here?

None of the libiconv libraries on my system seems to have that symbol. But the libintl also comes from nix store... (transmission copies the `.dylib`s rather than linking them, that's an issue for another day)
