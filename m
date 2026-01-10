From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 176 -> 182
Date: Sat, 10 Jan 2026 16:18:04 +0000
Message-ID: <477972.c3733144365@nixpkgs.nixlore.dev>
In-Reply-To: <477972@nixpkgs.nixlore.dev>
References: <477972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477972#issuecomment-3733144365
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--alias` corrected the model name in the response to match previous. I also cleaned up the test a bit with nicer error messages.
```nix
{
  lib ? (import ./. { }).lib,
  pkgs ? import ./. {
    config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "smollm2-135m"
      ];
  },
}:
pkgs.nixosTests.llama-swap
```
```log
machine: (finished: must succeed: curl -v -s --fail -H "Content-Type: application/json" -d '{"model": "smollm2-group-2", "messages": [{"role": "user", "content": "Say hello"}]}' http://localhost:8080/v1/chat/completions, in 5.98 seconds)
(finished: subtest: send request to smollm2-group-2, in 5.98 seconds)
subtest: response 2 is from smollm2-group-2
(finished: subtest: response 2 is from smollm2-group-2, in 0.00 seconds)
subtest: response 2 contains at least one item in "choices"
(finished: subtest: response 2 contains at least one item in "choices", in 0.00 seconds)
subtest: response 2 contains at least one "assistant" message
(finished: subtest: response 2 contains at least one "assistant" message, in 0.00 seconds)
subtest: first message (lowercase) in response 1 starts with "hello"
(finished: subtest: first message (lowercase) in response 1 starts with "hello", in 0.00 seconds)
subtest: check `/running` for both smollm2-group-1 and smollm2-group-2
machine: must succeed: curl -v -s --fail -H "Content-Type: application/json" http://localhost:8080/running
machine # * Host localhost:8080 was resolved.
machine # * IPv6: ::1
machine # * IPv4: 127.0.0.1
machine # *   Trying [::1]:8080...
machine # * connect to ::1 port 8080 from ::1 port 53486 failed: Connection refused
machine # *   Trying 127.0.0.1:8080...
machine # * Established connection to localhost (127.0.0.1 port 8080) from 127.0.0.1 port 50850
machine # * using HTTP/1.x
machine # [   36.326506] llama-swap[827]: [INFO] Request 127.0.0.1 "GET /running HTTP/1.1" 200 101 "curl/8.17.0" 53.917µs
machine # > GET /running HTTP/1.1
machine # > Host: localhost:8080
machine # > User-Agent: curl/8.17.0
machine # > Accept: */*
machine # > Content-Type: application/json
machine # >
machine # < HTTP/1.1 200 OK
machine # < Content-Type: application/json
machine # < Date: Sat, 10 Jan 2026 16:14:11 GMT
machine # < Content-Length: 101
machine # <
machine # { [101 bytes data]
machine # * Connection #0 to host localhost:8080 left intact
machine: (finished: must succeed: curl -v -s --fail -H "Content-Type: application/json" http://localhost:8080/running, in 0.03 seconds)
(finished: subtest: check `/running` for both smollm2-group-1 and smollm2-group-2, in 0.03 seconds)
(finished: subtest: runs smollm2-group-1 and smollm2-group-2, in 12.04 seconds)
(finished: run the VM test script, in 37.11 seconds)
test script finished in 37.14s
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)
copying 1 paths...
copying path '/nix/store/vxxhc4jgbrqqy1yd2c8d0m3s2y591f11-vm-test-run-llama-swap' from 'ssh-ng://morgen-user'...
/nix/store/vxxhc4jgbrqqy1yd2c8d0m3s2y591f11-vm-test-run-llama-swap
```
