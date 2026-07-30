From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Thu, 30 Jul 2026 07:46:19 +0000
Message-ID: <546987.c5128070383@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5128070383
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm: compiling qt6.qtwebengine with separateDebugInfo = true on top of 624af665418d3c65d544145b4d34ad696439570e results in 
```
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x2ce0): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x2e80): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3b9e): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3bc3): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3be8): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3c0d): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3cda): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3cff): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3e4d): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3e59): relocation truncated to fit: R_X86_64_32 against `.debug_info'
qtwebengine> obj/third_party/blink/renderer/modules/shapedetection/shapedetection/shapedetection_jumbo_1.o:(.debug_loclists+0x3e65): additional relocation overflows omitted from the output
```
so without further work it is not possible to debug qtwebengine. And given that it takes more than 3.5 hours on my machine I'm not volunteering.
