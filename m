From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Thu, 14 Aug 2025 05:50:05 +0000
Message-ID: <429486.c3187050927@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3187050927
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled inkscape with debug symbols, which points to a wrong initialization of GTK_IM_MODULE (note the insanely high `_M_allocated_capacity` = 517349139302). Do you have an idea where to look further?
```
Thread 1 (Thread 0xfffff5ab8020 (LWP 359199) ".inkscape-wrapp"):
#0  0x0000fffff25b1454 in __pthread_kill_implementation () from /nix/store/r7pnxs3cfl3qxwacj38iakpm5v1ch6lz-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x0000fffff255b75c in raise () from /nix/store/r7pnxs3cfl3qxwacj38iakpm5v1ch6lz-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#2  0x0000fffff5311398 in g_log_default_handler () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x0000fffff53116b0 in g_logv () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libglib-2.0.so.0
--Type <RET> for more, q to quit, c to continue without paging--
No symbol table info available.
#4  0x0000fffff5311954 in g_log () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x0000fffff3e9b99c in Glib::exception_handlers_invoke() () from /nix/store/hw6q9k9rsvrrf3kijnmcbc4c9gl5flxr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
No symbol table info available.
#6  0x0000fffff3ea4c60 in Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) () from /nix/store/hw6q9k9rsvrrf3kijnmcbc4c9gl5flxr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
No symbol table info available.
#7  0x0000fffff5ad9858 in g_closure_invoke () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgobject-2.0.so.0
No symbol table info available.
#8  0x0000fffff5af0fd4 in signal_emit_unlocked_R.isra.0 () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgobject-2.0.so.0
No symbol table info available.
#9  0x0000fffff5af274c in signal_emit_valist_unlocked () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgobject-2.0.so.0
No symbol table info available.
#10 0x0000fffff5af82b4 in g_signal_emit_valist () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgobject-2.0.so.0
No symbol table info available.
#11 0x0000fffff5af836c in g_signal_emit () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgobject-2.0.so.0
No symbol table info available.
#12 0x0000fffff33bfbb8 in g_application_real_local_command_line () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgio-2.0.so.0
No symbol table info available.
#13 0x0000fffff33bfd40 in g_application_run () from /nix/store/wl3p1w24bp2lzg1h3ijg1zfjq3m9i5v8-glib-2.84.3/lib/libgio-2.0.so.0
No symbol table info available.
#14 0x00000000004047d4 in main (argc=<optimized out>, argv=<optimized out>) at /nix/store/q6fgwyaj8f7ax8fv1xmyac1lx0vjqcpf-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/refptr.h:405
        varname = 0x406120 "GTK_IM_MODULE"
        gtk_im_module = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>}, _M_p = 0xffffffffd5e0 "fcitx"}, _M_string_length = 5, {_M_local_buf = "fcitx\000\000\000\334\032\222\362\377\377\000", _M_allocated_capacity = 517349139302}}
        ret = <optimized out>
```
Note: The same happens with `GTK_IM_MODULE=simple`:
```
#14 0x00000000004047d4 in main (argc=<optimized out>, argv=<optimized out>) at /nix/store/q6fgwyaj8f7ax8fv1xmyac1lx0vjqcpf-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/refptr.h:405
        varname = 0x406120 "GTK_IM_MODULE"
        gtk_im_module = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>}, _M_p = 0xffffffffd5e0 "simple"}, _M_string_length = 6, {_M_local_buf = "simple\000\000\334\032\222\362\377\377\000", _M_allocated_capacity = 111516417091955}}
        ret = <optimized out>
```
