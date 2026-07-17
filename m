From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_43: init at 43.1.0, electron-{bin,chromedriver}: drop x86_64-darwin support
Date: Fri, 17 Jul 2026 06:40:24 +0000
Message-ID: <537831.c4999777804@nixpkgs.nixlore.dev>
In-Reply-To: <537831@nixpkgs.nixlore.dev>
References: <537831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537831#issuecomment-4999777804
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron_43` should now build, I missed on more `gnFlag` (`node_openssl_path`).
The error was:
```
       > In file included from ../../third_party/electron_node/deps/openssl/openssl/crypto/asn1/a_verify.c:22:
       > ../../crypto/evp.h:11:10: fatal error: 'vector' file not found
       >    11 | #include <vector>
       >       |          ^~~~~~~~
       > 1 error generated.
       > [39865/46472] CXX obj/third_party/blink/renderer/controller/controller/v8_worker_memory_reporter.o
       > [39866/46472] CXX obj/third_party/blink/renderer/controller/controller/blink_initializer.o
       > [39867/46472] CXX obj/third_party/blink/renderer/controller/controller/v8_detailed_memory_reporter_impl.o
       > [39868/46472] CXX obj/third_party/blink/renderer/controller/controller/highest_pmf_reporter.o
       > [39869/46472] ACTION //third_party/blink/public/mojom:mojom_core_js__generator(//build/toolchain/linux/unbundle:default)
       > [39870/46472] CXX obj/third_party/blink/renderer/controller/controller/renderer_resource_coordinator_impl.o
       > [39871/46472] CXX obj/third_party/blink/renderer/controller/controller/blink_leak_detector.o
       > [39872/46472] ACTION //third_party/blink/public/mojom:mojom_platform_js__generator(//build/toolchain/linux/unbundle:default)
       > [39873/46472] CXX obj/third_party/blink/renderer/controller/controller/dev_tools_frontend_impl.o
       > ninja: build stopped: subcommand failed.
```
