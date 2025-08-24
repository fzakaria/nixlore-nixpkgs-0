From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 24 Aug 2025 03:41:41 +0000
Message-ID: <427944.c3217721715@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3217721715
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but this is kind of hacky and I want to properly handle the linking

should I feel bad about all the places I'm adding missing include dirs with cxxflags and haven't made an upstream fix yet 😭

----- Original message -----
A very quick hack is to put this in rocFFT:

  postPatch = ''
    substituteInPlace library/src/CMakeLists.txt \
      --replace-fail 'set( ROCFFT_RTC_LINK_LIBS -L''${ROCM_PATH}/lib -lhiprtc -ldl )' \
                     'set( ROCFFT_RTC_LINK_LIBS hip::host )' \
  '';
but this is kind of hacky and I want to properly handle the linking.

—
Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3217562807>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAF7A2ARL55HCOAYKFSLHV33PEKAVAVCNFSM6AAAAACCHO7JNCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTEMJXGU3DEOBQG4>.
You are receiving this because you were mentioned.Message ID: ***@***.***>
