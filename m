From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Fri, 22 Aug 2025 12:01:24 +0000
Message-ID: <435633.c3214125428@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3214125428
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just sharing a bit more context in case other folks come here in the future to try this out:

https://github.com/mccurdyc/playground/blob/main/wasm/src/lib.rs
```rust
// https://github.com/proxy-wasm/spec/blob/main/docs/WebAssembly-in-Envoy.md
// https://github.com/proxy-wasm/proxy-wasm-rust-sdk/blob/main/examples/hello_world/src/lib.rs
// https://content.red-badger.com/resources/extending-istio-with-rust-and-webassembly

use log::info;
use proxy_wasm as wasm;

#[unsafe(no_mangle)]
pub fn _start() {
    proxy_wasm::set_log_level(wasm::types::LogLevel::Trace);
    proxy_wasm::set_http_context(
        |context_id, _root_context_id| -> Box<dyn wasm::traits::HttpContext> {
            Box::new(HelloWorld { context_id })
        },
    )
}

struct HelloWorld {
    context_id: u32,
}

impl wasm::traits::Context for HelloWorld {}

impl wasm::traits::HttpContext for HelloWorld {
    fn on_http_response_headers(&mut self, num_headers: usize, _: bool) -> wasm::types::Action {
        info!("Got {} HTTP headers in #{}.", num_headers, self.context_id);

        self.set_http_response_header("x-hello", Some("Hello from WASM!"));

        wasm::types::Action::Continue
    }
}
```
```bash
[mccurdyc@nuc] [playground/wasm] [[!] main]rs:v1.87.0                                                                                                    
08:00:44 %% curl -sv localhost:10001/ 2>&1 | rg 'x-hello'                                                                                                
< x-hello: Hello from WASM!   
```
```bash
# envoy server log
...
[2025-08-22 08:00:45.836][2499202][info][wasm] [source/extensions/common/wasm/context.cc:1149] wasm log my_vm: Got 3 HTTP headers in #3.       
```
