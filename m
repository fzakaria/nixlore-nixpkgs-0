From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ponyc: pony-lsp crashes with SIGILL
Date: Tue, 03 Nov 2026 20:55:32 +0000
Message-ID: <534591.c6615211109@nixpkgs.nixlore.dev>
In-Reply-To: <534591@nixpkgs.nixlore.dev>
References: <534591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534591#issuecomment-6615211109
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked again, this still happens on nixpkgs ea9e3ef341e11c193537f674f821a99f9f436729

`coredumpctl info` output:
```
           PID: 102697 (pony-lsp)
           TID: 103021 (pony-lsp)
           UID: 1000 (vavakado)
           GID: 100 (users)
        Signal: 4 (ILL) si_code: ILL_ILLOPN
     Timestamp: Tue 2026-11-03 22:51:23 IST (45s ago)
  Command Line: pony-lsp
    Executable: /nix/store/fww1cj0lf70kkwcjxjpqg2269z34w4sc-ponyc-0.68.0/lib/pony/0.68.0/bin/pony-lsp
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/kitty-70322-0.scope
          Unit: user@1000.service
     User Unit: kitty-70322-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (vavakado)
       Boot ID: dac5f4bea01b44d8968276f472bd532e
    Machine ID: 9ff4bfb235544846a597613636b53700
      Hostname: niobe
       Storage: /var/lib/systemd/coredump/core.pony-lsp.1000.dac5f4bea01b44d8968276f472bd532e.102697.1793739083000000.zst (present)
  Size on Disk: 633.4K
       Message: Process 102697 (pony-lsp) of user 1000 dumped core.
                
                Module libgcc_s.so.1 without build-id.
                Module libatomic.so.1 without build-id.
                Module libz.so.1 without build-id.
                Stack trace of thread 103021:
                #0  0x00005ee80f1abc08 n/a (pony-lsp + 0x2713c08)
                #1  0x00005ee80f118431 Main_Dispatch (pony-lsp + 0x2680431)
                #2  0x00005ee815d7db2b ponyint_actor_run (pony-lsp + 0x92e5b2b)
                #3  0x00005ee815d8a9ab run_thread (pony-lsp + 0x92f29ab)
                #4  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #5  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 103018:
                #0  0x00005ee815d8b6e9 ponyint_mpmcq_pop (pony-lsp + 0x92f36e9)
                #1  0x00005ee815d8a965 run_thread (pony-lsp + 0x92f2965)
                #2  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #3  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 103019:
                #0  0x00005ee815d88d72 ponyint_cpu_tick (pony-lsp + 0x92f0d72)
                #1  0x00005ee815d8aacd run_thread (pony-lsp + 0x92f2acd)
                #2  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #3  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 103022:
                #0  0x00005ee815d7d2e0 ponyint_actor_getnoblock (pony-lsp + 0x92e52e0)
                #1  0x00005ee815d8aba7 run_thread (pony-lsp + 0x92f2ba7)
                #2  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #3  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 103020:
                #0  0x00005ee815d88dff ponyint_cpu_core_pause (pony-lsp + 0x92f0dff)
                #1  0x00005ee815d8ab3e run_thread (pony-lsp + 0x92f2b3e)
                #2  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #3  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 102697:
                #0  0x00007332efdb4472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007332efd4f88d __sigtimedwait (libc.so.6 + 0x4388d)
                #2  0x00007332efd4ee30 sigwait (libc.so.6 + 0x42e30)
                #3  0x00005ee815d886e8 ponyint_thread_suspend (pony-lsp + 0x92f06e8)
                #4  0x00005ee815d8a3ca ponyint_sched_start (pony-lsp + 0x92f23ca)
                #5  0x00005ee815d8beae pony_start (pony-lsp + 0x92f3eae)
                #6  0x00005ee80f22c8e2 main (pony-lsp + 0x27948e2)
                #7  0x00007332efd37391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #8  0x00007332efd374a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #9  0x00005ee80f115b65 _start (pony-lsp + 0x267db65)
                
                Stack trace of thread 103017:
                #0  0x00007332efdb4472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007332efe37fbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00005ee815d7e4c9 ponyint_asio_backend_dispatch (pony-lsp + 0x92e64c9)
                #3  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #4  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 103023:
                #0  0x00005ee815d88d72 ponyint_cpu_tick (pony-lsp + 0x92f0d72)
                #1  0x00005ee815d8aacd run_thread (pony-lsp + 0x92f2acd)
                #2  0x00007332efdab751 start_thread (libc.so.6 + 0x9f751)
                #3  0x00007332efe37a4c __clone3 (libc.so.6 + 0x12ba4c)
                ELF object binary architecture: AMD x86-64
```

CCing: @redvers @numinit @kamilchm
