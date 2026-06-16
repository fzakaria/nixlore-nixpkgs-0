From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crash report
Date: Tue, 16 Jun 2026 14:59:18 +0000
Message-ID: <532348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532348
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably the same as #531558, this [overlay](https://github.com/NixOS/nixpkgs/issues/531558#issuecomment-4700833589) seems to work for me.

Gimp Version Information
```
GNU Image Manipulation Program version 3.2.4
git-describe: GIMP_3_2_4
Build: unknown rev 0 for linux
# C compiler #
gcc-15.2.0
# Libraries #
using babl version 0.1.126 (compiled against version 0.1.126)
using GEGL version 0.4.70 (compiled against version 0.4.70)
using GLib version 2.88.1 (compiled against version 2.88.1)
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.52 (compiled against version 3.24.52)
using Pango version 1.57.1 (compiled against version 1.57.1)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8

```
> fatal error: Abandon

Stack trace
```
# Stack traces obtained from PID 717181 - Thread 717181 #

(lldb) process attach --pid 717181
Process 717181 stopped
* thread #1, name = 'gimp-3.2', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch + 50
libc.so.6`__syscall_cancel_arch_end:
->  0x788493ca6922 <+0>:  retq   
    0x788493ca6923 <+1>:  nopw   %cs:(%rax,%rax)
    0x788493ca692d <+11>: nopw   %cs:(%rax,%rax)
    0x788493ca6937 <+21>: nopw   (%rax,%rax)
  thread #2, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #3, name = 'pool-spawner', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #4, name = 'gmain', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
libc.so.6`__syscall_cancel_arch_end:
->  0x788493ca6922 <+0>:  retq   
    0x788493ca6923 <+1>:  nopw   %cs:(%rax,%rax)
    0x788493ca692d <+11>: nopw   %cs:(%rax,%rax)
    0x788493ca6937 <+21>: nopw   (%rax,%rax)
  thread #5, name = 'gdbus', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
libc.so.6`__syscall_cancel_arch_end:
->  0x788493ca6922 <+0>:  retq   
    0x788493ca6923 <+1>:  nopw   %cs:(%rax,%rax)
    0x788493ca692d <+11>: nopw   %cs:(%rax,%rax)
    0x788493ca6937 <+21>: nopw   (%rax,%rax)
  thread #6, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #7, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #8, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #9, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #10, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #11, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #12, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #13, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #14, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #15, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #16, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #17, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #18, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #19, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #20, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #21, name = 'pool-0', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #22, name = 'dconf worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
libc.so.6`__syscall_cancel_arch_end:
->  0x788493ca6922 <+0>:  retq   
    0x788493ca6923 <+1>:  nopw   %cs:(%rax,%rax)
    0x788493ca692d <+11>: nopw   %cs:(%rax,%rax)
    0x788493ca6937 <+21>: nopw   (%rax,%rax)
  thread #23, name = 'async', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #24, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #25, name = 'pool-1', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
  thread #26, name = 'pool-2', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
libc.so.6`syscall:
->  0x788493d2320d <+29>: cmpq   $-0xfff, %rax             ; imm = 0xF001 
    0x788493d23213 <+35>: jae    0x788493d23216            ; <+38>
    0x788493d23215 <+37>: retq   
    0x788493d23216 <+38>: movq   0xd8bc3(%rip), %rcx       ; _GLOBAL_OFFSET_TABLE_ + 640
Executable binary set to "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/bin/gimp-3.2".
Architecture set to: x86_64-unknown-linux-gnu.
(lldb) thread list
Process 717181 stopped
* thread #1: tid = 717181, 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch + 50, name = 'gimp-3.2', stop reason = signal SIGSTOP
  thread #2: tid = 717185, 0x0000788493d2320d libc.so.6`syscall + 29, name = '[pango] fontcon', stop reason = signal SIGSTOP
  thread #3: tid = 717186, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'pool-spawner', stop reason = signal SIGSTOP
  thread #4: tid = 717187, 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end, name = 'gmain', stop reason = signal SIGSTOP
  thread #5: tid = 717188, 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end, name = 'gdbus', stop reason = signal SIGSTOP
  thread #6: tid = 717189, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #7: tid = 717190, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #8: tid = 717191, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #9: tid = 717192, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #10: tid = 717193, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #11: tid = 717194, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #12: tid = 717195, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #13: tid = 717196, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #14: tid = 717197, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #15: tid = 717198, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #16: tid = 717199, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #17: tid = 717200, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #18: tid = 717201, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #19: tid = 717202, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #20: tid = 717203, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'worker', stop reason = signal SIGSTOP
  thread #21: tid = 717204, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'pool-0', stop reason = signal SIGSTOP
  thread #22: tid = 717205, 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end, name = 'dconf worker', stop reason = signal SIGSTOP
  thread #23: tid = 717209, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'async', stop reason = signal SIGSTOP
  thread #24: tid = 717219, 0x0000788493d2320d libc.so.6`syscall + 29, name = '[pango] fontcon', stop reason = signal SIGSTOP
  thread #25: tid = 717246, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'pool-1', stop reason = signal SIGSTOP
  thread #26: tid = 717247, 0x0000788493d2320d libc.so.6`syscall + 29, name = 'pool-2', stop reason = signal SIGSTOP
(lldb) thread backtrace all
* thread #1, name = 'gimp-3.2', stop reason = signal SIGSTOP
  * frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch + 50
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d7e libc.so.6`read + 30
    frame #4: 0x0000788495ac7369 libgimpbase-3.0.so.0`gimp_stack_trace_print + 777
    frame #5: 0x00005b948921e75c gimp-3.2`gimp_eek + 380
    frame #6: 0x00005b948921ede8 gimp-3.2`gimp_fatal_error + 24
    frame #7: 0x00005b9489221db1 gimp-3.2`gimp_sigfatal_handler + 33
    frame #8: 0x0000788493c42790 libc.so.6`__restore_rt
    frame #9: 0x0000788493c9fdcc libc.so.6`__pthread_kill_implementation + 300
    frame #10: 0x0000788493c4265e libc.so.6`raise + 30
    frame #11: 0x0000788493c29350 libc.so.6`abort + 38
    frame #12: 0x000078849545d0ee libglib-2.0.so.0`_g_log_abort.cold + 10
    frame #13: 0x00007884954a8d7a libglib-2.0.so.0`g_log_default_handler + 266
    frame #14: 0x00007884954a9026 libglib-2.0.so.0`g_logv + 598
    frame #15: 0x00007884954a93bf libglib-2.0.so.0`g_log + 143
    frame #16: 0x000078849511a095 libgio-2.0.so.0`g_settings_set_property + 373
    frame #17: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #18: 0x00007884955bb0e8 libgobject-2.0.so.0`g_object_new_internal.part.0 + 424
    frame #19: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #20: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #21: 0x00007884945acbfc libgtk-3.so.0`_gtk_file_chooser_get_settings_for_widget + 108
    frame #22: 0x00007884945ae950 libgtk-3.so.0`gtk_file_chooser_widget_get_default_size + 48
    frame #23: 0x00007884945a7a69 libgtk-3.so.0`file_chooser_widget_default_size_changed + 89
    frame #24: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #25: 0x00007884955c914a libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 2122
    frame #26: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #27: 0x00007884955d0b05 libgobject-2.0.so.0`g_signal_emit_by_name + 517
    frame #28: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #29: 0x00007884955bd7f2 libgobject-2.0.so.0`g_object_setv + 338
    frame #30: 0x00007884955beb3d libgobject-2.0.so.0`g_object_set_property + 29
    frame #31: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #32: 0x00007884955bdc8d libgobject-2.0.so.0`g_object_set_valist + 541
    frame #33: 0x00007884955be9b7 libgobject-2.0.so.0`g_object_set + 183
    frame #34: 0x0000788495630a24 libgimpwidgets-3.0.so.0`gimp_color_profile_chooser_dialog_constructed + 308
    frame #35: 0x00007884955bb10a libgobject-2.0.so.0`g_object_new_internal.part.0 + 458
    frame #36: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #37: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #38: 0x0000788495630ea6 libgimpwidgets-3.0.so.0`gimp_color_profile_chooser_dialog_new + 710
    frame #39: 0x00005b948944445b gimp-3.2`gimp_statusbar_init + 2475
    frame #40: 0x00007884955d7f41 libgobject-2.0.so.0`g_type_create_instance + 657
    frame #41: 0x00007884955baf74 libgobject-2.0.so.0`g_object_new_internal.part.0 + 52
    frame #42: 0x00007884955bc67c libgobject-2.0.so.0`g_object_new_with_properties + 588
    frame #43: 0x00007884955bd699 libgobject-2.0.so.0`g_object_new + 201
    frame #44: 0x00005b94894394fb gimp-3.2`gimp_display_shell_constructed + 2555
    frame #45: 0x00007884955bb10a libgobject-2.0.so.0`g_object_new_internal.part.0 + 458
    frame #46: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #47: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #48: 0x00005b9489436af1 gimp-3.2`gimp_display_shell_new + 209
    frame #49: 0x00005b94894230f1 gimp-3.2`gimp_display_new + 337
    frame #50: 0x00005b9489266e64 gimp-3.2`gui_display_create + 132
    frame #51: 0x00005b948925f066 gimp-3.2`gui_restore_after_callback + 1750
    frame #52: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #53: 0x00007884955c974e libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 3662
    frame #54: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #55: 0x00007884955d0804 libgobject-2.0.so.0`g_signal_emit_valist + 52
    frame #56: 0x00007884955d08cf libgobject-2.0.so.0`g_signal_emit + 143
    frame #57: 0x00005b9489027229 gimp-3.2`gimp_restore + 265
    frame #58: 0x00005b948921dc2c gimp-3.2`app_activate_callback + 252
    frame #59: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #60: 0x00007884955c914a libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 2122
    frame #61: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #62: 0x00007884955d0804 libgobject-2.0.so.0`g_signal_emit_valist + 52
    frame #63: 0x00007884955d08cf libgobject-2.0.so.0`g_signal_emit + 143
    frame #64: 0x00007884951005b6 libgio-2.0.so.0`g_application_activate + 166
    frame #65: 0x0000788495100a20 libgio-2.0.so.0`g_application_real_local_command_line + 704
    frame #66: 0x0000788495100be1 libgio-2.0.so.0`g_application_run + 273
    frame #67: 0x00005b948921e28d gimp-3.2`app_run + 525
    frame #68: 0x00005b94890251fb gimp-3.2`main + 923
    frame #69: 0x0000788493c2b285 libc.so.6`__libc_start_call_main + 117
    frame #70: 0x0000788493c2b338 libc.so.6`__libc_start_main@@GLIBC_2.34 + 136
    frame #71: 0x00005b9489025465 gimp-3.2`_start + 37
  thread #2, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954635a8 libglib-2.0.so.0`g_async_queue_pop + 40
    frame #4: 0x00007884952699c5 libpangoft2-1.0.so.0`fc_thread_func + 37
    frame #5: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #6: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #7: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #3, name = 'pool-spawner', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954d3ee4 libglib-2.0.so.0`g_thread_pool_spawn_thread + 100
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #4, name = 'gmain', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fadf libglib-2.0.so.0`g_main_context_iteration + 47
    frame #6: 0x000078849549fb31 libglib-2.0.so.0`glib_worker_main + 33
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #5, name = 'gdbus', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fd37 libglib-2.0.so.0`g_main_loop_run + 119
    frame #6: 0x0000788495143a2e libgio-2.0.so.0`gdbus_shared_thread_func + 30
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #6, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #7, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #8, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #9, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #10, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #11, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #12, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #13, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #14, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #15, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #16, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #17, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #18, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #19, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #20, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #21, name = 'pool-0', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #22, name = 'dconf worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fadf libglib-2.0.so.0`g_main_context_iteration + 47
    frame #6: 0x000078848056e86d libdconfsettings.so`dconf_gdbus_worker_thread + 45
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #23, name = 'async', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00005b94890a559e gimp-3.2`gimp_parallel_run_async_thread_func + 286
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #24, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954635a8 libglib-2.0.so.0`g_async_queue_pop + 40
    frame #4: 0x00007884952699c5 libpangoft2-1.0.so.0`fc_thread_func + 37
    frame #5: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #6: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #7: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #25, name = 'pool-1', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #26, name = 'pool-2', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
(lldb) bt all
* thread #1, name = 'gimp-3.2', stop reason = signal SIGSTOP
  * frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch + 50
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d7e libc.so.6`read + 30
    frame #4: 0x0000788495ac7369 libgimpbase-3.0.so.0`gimp_stack_trace_print + 777
    frame #5: 0x00005b948921e75c gimp-3.2`gimp_eek + 380
    frame #6: 0x00005b948921ede8 gimp-3.2`gimp_fatal_error + 24
    frame #7: 0x00005b9489221db1 gimp-3.2`gimp_sigfatal_handler + 33
    frame #8: 0x0000788493c42790 libc.so.6`__restore_rt
    frame #9: 0x0000788493c9fdcc libc.so.6`__pthread_kill_implementation + 300
    frame #10: 0x0000788493c4265e libc.so.6`raise + 30
    frame #11: 0x0000788493c29350 libc.so.6`abort + 38
    frame #12: 0x000078849545d0ee libglib-2.0.so.0`_g_log_abort.cold + 10
    frame #13: 0x00007884954a8d7a libglib-2.0.so.0`g_log_default_handler + 266
    frame #14: 0x00007884954a9026 libglib-2.0.so.0`g_logv + 598
    frame #15: 0x00007884954a93bf libglib-2.0.so.0`g_log + 143
    frame #16: 0x000078849511a095 libgio-2.0.so.0`g_settings_set_property + 373
    frame #17: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #18: 0x00007884955bb0e8 libgobject-2.0.so.0`g_object_new_internal.part.0 + 424
    frame #19: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #20: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #21: 0x00007884945acbfc libgtk-3.so.0`_gtk_file_chooser_get_settings_for_widget + 108
    frame #22: 0x00007884945ae950 libgtk-3.so.0`gtk_file_chooser_widget_get_default_size + 48
    frame #23: 0x00007884945a7a69 libgtk-3.so.0`file_chooser_widget_default_size_changed + 89
    frame #24: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #25: 0x00007884955c914a libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 2122
    frame #26: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #27: 0x00007884955d0b05 libgobject-2.0.so.0`g_signal_emit_by_name + 517
    frame #28: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #29: 0x00007884955bd7f2 libgobject-2.0.so.0`g_object_setv + 338
    frame #30: 0x00007884955beb3d libgobject-2.0.so.0`g_object_set_property + 29
    frame #31: 0x00007884955b8568 libgobject-2.0.so.0`object_set_property + 168
    frame #32: 0x00007884955bdc8d libgobject-2.0.so.0`g_object_set_valist + 541
    frame #33: 0x00007884955be9b7 libgobject-2.0.so.0`g_object_set + 183
    frame #34: 0x0000788495630a24 libgimpwidgets-3.0.so.0`gimp_color_profile_chooser_dialog_constructed + 308
    frame #35: 0x00007884955bb10a libgobject-2.0.so.0`g_object_new_internal.part.0 + 458
    frame #36: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #37: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #38: 0x0000788495630ea6 libgimpwidgets-3.0.so.0`gimp_color_profile_chooser_dialog_new + 710
    frame #39: 0x00005b948944445b gimp-3.2`gimp_statusbar_init + 2475
    frame #40: 0x00007884955d7f41 libgobject-2.0.so.0`g_type_create_instance + 657
    frame #41: 0x00007884955baf74 libgobject-2.0.so.0`g_object_new_internal.part.0 + 52
    frame #42: 0x00007884955bc67c libgobject-2.0.so.0`g_object_new_with_properties + 588
    frame #43: 0x00007884955bd699 libgobject-2.0.so.0`g_object_new + 201
    frame #44: 0x00005b94894394fb gimp-3.2`gimp_display_shell_constructed + 2555
    frame #45: 0x00007884955bb10a libgobject-2.0.so.0`g_object_new_internal.part.0 + 458
    frame #46: 0x00007884955bd2bb libgobject-2.0.so.0`g_object_new_valist + 1675
    frame #47: 0x00007884955bd66b libgobject-2.0.so.0`g_object_new + 155
    frame #48: 0x00005b9489436af1 gimp-3.2`gimp_display_shell_new + 209
    frame #49: 0x00005b94894230f1 gimp-3.2`gimp_display_new + 337
    frame #50: 0x00005b9489266e64 gimp-3.2`gui_display_create + 132
    frame #51: 0x00005b948925f066 gimp-3.2`gui_restore_after_callback + 1750
    frame #52: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #53: 0x00007884955c974e libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 3662
    frame #54: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #55: 0x00007884955d0804 libgobject-2.0.so.0`g_signal_emit_valist + 52
    frame #56: 0x00007884955d08cf libgobject-2.0.so.0`g_signal_emit + 143
    frame #57: 0x00005b9489027229 gimp-3.2`gimp_restore + 265
    frame #58: 0x00005b948921dc2c gimp-3.2`app_activate_callback + 252
    frame #59: 0x00007884955b31bc libgobject-2.0.so.0`g_closure_invoke + 412
    frame #60: 0x00007884955c914a libgobject-2.0.so.0`signal_emit_unlocked_R.isra.0 + 2122
    frame #61: 0x00007884955cabcc libgobject-2.0.so.0`signal_emit_valist_unlocked + 3964
    frame #62: 0x00007884955d0804 libgobject-2.0.so.0`g_signal_emit_valist + 52
    frame #63: 0x00007884955d08cf libgobject-2.0.so.0`g_signal_emit + 143
    frame #64: 0x00007884951005b6 libgio-2.0.so.0`g_application_activate + 166
    frame #65: 0x0000788495100a20 libgio-2.0.so.0`g_application_real_local_command_line + 704
    frame #66: 0x0000788495100be1 libgio-2.0.so.0`g_application_run + 273
    frame #67: 0x00005b948921e28d gimp-3.2`app_run + 525
    frame #68: 0x00005b94890251fb gimp-3.2`main + 923
    frame #69: 0x0000788493c2b285 libc.so.6`__libc_start_call_main + 117
    frame #70: 0x0000788493c2b338 libc.so.6`__libc_start_main@@GLIBC_2.34 + 136
    frame #71: 0x00005b9489025465 gimp-3.2`_start + 37
  thread #2, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954635a8 libglib-2.0.so.0`g_async_queue_pop + 40
    frame #4: 0x00007884952699c5 libpangoft2-1.0.so.0`fc_thread_func + 37
    frame #5: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #6: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #7: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #3, name = 'pool-spawner', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954d3ee4 libglib-2.0.so.0`g_thread_pool_spawn_thread + 100
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #4, name = 'gmain', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fadf libglib-2.0.so.0`g_main_context_iteration + 47
    frame #6: 0x000078849549fb31 libglib-2.0.so.0`glib_worker_main + 33
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #5, name = 'gdbus', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fd37 libglib-2.0.so.0`g_main_loop_run + 119
    frame #6: 0x0000788495143a2e libgio-2.0.so.0`gdbus_shared_thread_func + 30
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #6, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #7, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #8, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #9, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #10, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #11, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #12, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #13, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #14, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #15, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #16, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #17, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #18, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #19, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #20, name = 'worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x000078849537768d libgegl-0.4.so.0`gegl_parallel_distribute_thread_func + 61
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #21, name = 'pool-0', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #22, name = 'dconf worker', stop reason = signal SIGSTOP
    frame #0: 0x0000788493ca6922 libc.so.6`__syscall_cancel_arch_end
    frame #1: 0x0000788493c9a00c libc.so.6`__internal_syscall_cancel + 92
    frame #2: 0x0000788493c9a084 libc.so.6`__syscall_cancel + 20
    frame #3: 0x0000788493d17d36 libc.so.6`ppoll + 70
    frame #4: 0x000078849549f308 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 984
    frame #5: 0x000078849549fadf libglib-2.0.so.0`g_main_context_iteration + 47
    frame #6: 0x000078848056e86d libdconfsettings.so`dconf_gdbus_worker_thread + 45
    frame #7: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #8: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #9: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #23, name = 'async', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00005b94890a559e gimp-3.2`gimp_parallel_run_async_thread_func + 286
    frame #3: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #4: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #5: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #24, name = '[pango] fontcon', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d3457 libglib-2.0.so.0`g_cond_wait + 71
    frame #2: 0x00007884954630ac libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 236
    frame #3: 0x00007884954635a8 libglib-2.0.so.0`g_async_queue_pop + 40
    frame #4: 0x00007884952699c5 libpangoft2-1.0.so.0`fc_thread_func + 37
    frame #5: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #6: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #7: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #25, name = 'pool-1', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44
  thread #26, name = 'pool-2', stop reason = signal SIGSTOP
    frame #0: 0x0000788493d2320d libc.so.6`syscall + 29
    frame #1: 0x00007884954d397b libglib-2.0.so.0`g_cond_wait_until + 219
    frame #2: 0x000078849546306d libglib-2.0.so.0`g_async_queue_pop_intern_unlocked + 173
    frame #3: 0x00007884954d4452 libglib-2.0.so.0`g_thread_pool_thread_proxy + 498
    frame #4: 0x00007884954d3c2e libglib-2.0.so.0`g_thread_proxy + 94
    frame #5: 0x0000788493c9dd53 libc.so.6`start_thread + 739
    frame #6: 0x0000788493d2563c libc.so.6`__clone3 + 44

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532348
