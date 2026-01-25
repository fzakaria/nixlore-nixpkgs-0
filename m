From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: duktape
Date: Sun, 25 Jan 2026 17:26:03 +0000
Message-ID: <483698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483698
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

88d3861acdd3d2f0e361767018218e51810df8a1

### Introduction

Building **duktape** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A duktape && nix-build '<nixpkgs>' -A duktape --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#duktape && nix build nixpkgs#duktape --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A duktape)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#duktape)
```
### Diffoscope log
```console
--- /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0
+++ /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0.check
│   --- /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0/bin
├── +++ /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0.check/bin
│ │   --- /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0/bin/duk
│ ├── +++ /nix/store/vd89n2z0m5qpx3z5yxbj5ma7gx7xmfhx-duktape-2.7.0.check/bin/duk
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -305,15 +305,15 @@
│ │ │     232: 0000000000013b58   112 FUNC    LOCAL  DEFAULT   12 duk__handle_yield
│ │ │     233: 0000000000013c4c   108 FUNC    LOCAL  DEFAULT   12 duk__handle_finally
│ │ │     234: 0000000000012e98   136 FUNC    LOCAL  DEFAULT   12 duk_hthread_catcher_unwind_norz
│ │ │     235: 0000000000012ffc   196 FUNC    LOCAL  DEFAULT   12 duk__set_catcher_regs_norz.isra.0
│ │ │     236: 0000000000013bc8   132 FUNC    LOCAL  DEFAULT   12 duk__reconfig_valstack_ecma_catcher
│ │ │     237: 000000000002d0b4    68 FUNC    LOCAL  DEFAULT   12 duk_hthread_terminate
│ │ │     238: 000000000000f3f0  3312 FUNC    LOCAL  DEFAULT   12 duk__handle_call_raw
│ │ │ +   239: 0000000000015110   144 FUNC    LOCAL  DEFAULT   12 duk__call_thread_state_update
│ │ │ -   239: 00000000000151dc   144 FUNC    LOCAL  DEFAULT   12 duk__call_thread_state_update
│ │ │     240: 0000000000016a78    88 FUNC    LOCAL  DEFAULT   12 duk__call_c_recursion_limit_check_slowpath
│ │ │     241: 000000000002610c   128 FUNC    LOCAL  DEFAULT   12 duk__coerce_nonstrict_this_binding
│ │ │     242: 0000000000023568   420 FUNC    LOCAL  DEFAULT   12 duk__activation_unwind_nofree_norz
│ │ │     243: 00000000000130c0   184 FUNC    LOCAL  DEFAULT   12 duk_remove_n
│ │ │     244: 00000000000187c4    72 FUNC    LOCAL  DEFAULT   12 duk_valstack_grow_check_throw
│ │ │     245: 0000000000021d08   268 FUNC    LOCAL  DEFAULT   12 duk_create_activation_environment_record
│ │ │     246: 000000000001c348   148 FUNC    LOCAL  DEFAULT   12 duk_push_object_helper
│ │ │ @@ -394,16 +394,16 @@
│ │ │     321: 0000000000014d34   356 FUNC    LOCAL  DEFAULT   12 duk_push_class_string_tval
│ │ │     322: 0000000000021868    64 FUNC    LOCAL  DEFAULT   12 duk_get_prop_stridx
│ │ │     323: 0000000000014e98   492 FUNC    LOCAL  DEFAULT   12 duk__push_string_tval_readable
│ │ │     324: 000000000001bcac   400 FUNC    LOCAL  DEFAULT   12 duk__push_hstring_readable_unicode
│ │ │     325: 0000000000003294    28 FUNC    LOCAL  DEFAULT   12 duk_push_string_readable
│ │ │     326: 00000000000032b0   228 FUNC    LOCAL  DEFAULT   12 duk_err_create_and_throw
│ │ │     327: 000000000000345c    44 FUNC    LOCAL  DEFAULT   12 duk__json_dec_syntax_error
│ │ │ +   328: 00000000000151a0   108 FUNC    LOCAL  DEFAULT   12 duk__json_dec_decode_hex_escape
│ │ │ +   329: 000000000001520c    96 FUNC    LOCAL  DEFAULT   12 duk__json_dec_req_stridx
│ │ │ -   328: 0000000000015110   108 FUNC    LOCAL  DEFAULT   12 duk__json_dec_decode_hex_escape
│ │ │ -   329: 000000000001517c    96 FUNC    LOCAL  DEFAULT   12 duk__json_dec_req_stridx
│ │ │     330: 0000000000003488    76 FUNC    LOCAL  DEFAULT   12 duk_err_require_type_index.constprop.0
│ │ │     331: 0000000000015454   164 FUNC    LOCAL  DEFAULT   12 duk__get_buffer_helper
│ │ │     332: 00000000000155d8   164 FUNC    LOCAL  DEFAULT   12 duk__api_coerce_d2ui
│ │ │     333: 000000000001569c   180 FUNC    LOCAL  DEFAULT   12 duk__api_coerce_d2i
│ │ │     334: 00000000000158e0    84 FUNC    LOCAL  DEFAULT   12 duk_require_hbuffer
│ │ │     335: 0000000000015934   100 FUNC    LOCAL  DEFAULT   12 duk_require_hthread
│ │ │     336: 000000000001599c    92 FUNC    LOCAL  DEFAULT   12 duk_require_hstring_notsymbol
│ │ ├── readelf --wide --debug-dump=frames {}
│ │ │ @@ -11,15 +11,15 @@
│ │ │    0xfffffffffffc2ee8 (offset: 0x2f34) -> 0x3f34 fde=[  1fe8]
│ │ │    0xfffffffffffc2f8c (offset: 0x2fd8) -> 0x3f54 fde=[  2008]
│ │ │    0xfffffffffffc300c (offset: 0x3058) -> 0x4020 fde=[  20d4]
│ │ │    0xfffffffffffc3094 (offset: 0x30e0) -> 0x4090 fde=[  2144]
│ │ │    0xfffffffffffc3248 (offset: 0x3294) -> 0x4340 fde=[  23f4]
│ │ │    0xfffffffffffc3264 (offset: 0x32b0) -> 0x4378 fde=[  242c]
│ │ │    0xfffffffffffc3348 (offset: 0x3394) -> 0x43a0 fde=[  2454]
│ │ │ +  0xfffffffffffc3410 (offset: 0x345c) -> 0x43e0 fde=[  2494]
│ │ │ -  0xfffffffffffc3410 (offset: 0x345c) -> 0x43c4 fde=[  2478]
│ │ │    0xfffffffffffc343c (offset: 0x3488) -> 0x4460 fde=[  2514]
│ │ │    0xfffffffffffc3488 (offset: 0x34d4) -> 0x4c14 fde=[  2cc8]
│ │ │    0xfffffffffffc34a4 (offset: 0x34f0) -> 0x4c80 fde=[  2d34]
│ │ │    0xfffffffffffc34b8 (offset: 0x3504) -> 0x4d58 fde=[  2e0c]
│ │ │    0xfffffffffffc34cc (offset: 0x3518) -> 0x4ee8 fde=[  2f9c]
│ │ │    0xfffffffffffc34e0 (offset: 0x352c) -> 0x4f24 fde=[  2fd8]
│ │ │    0xfffffffffffc34f4 (offset: 0x3540) -> 0x50e8 fde=[  319c]
│ │ │ @@ -312,17 +312,17 @@
│ │ │    0xfffffffffffd4958 (offset: 0x149a4) -> 0x424c fde=[  2300]
│ │ │    0xfffffffffffd4a34 (offset: 0x14a80) -> 0x4270 fde=[  2324]
│ │ │    0xfffffffffffd4cc8 (offset: 0x14d14) -> 0x42bc fde=[  2370]
│ │ │    0xfffffffffffd4ce8 (offset: 0x14d34) -> 0x42dc fde=[  2390]
│ │ │    0xfffffffffffd4e4c (offset: 0x14e98) -> 0x4304 fde=[  23b8]
│ │ │    0xfffffffffffd5038 (offset: 0x15084) -> 0x432c fde=[  23e0]
│ │ │    0xfffffffffffd5040 (offset: 0x1508c) -> 0x435c fde=[  2410]
│ │ │ +  0xfffffffffffd50c4 (offset: 0x15110) -> 0x43c4 fde=[  2478]
│ │ │ +  0xfffffffffffd5154 (offset: 0x151a0) -> 0x43f8 fde=[  24ac]
│ │ │ +  0xfffffffffffd51c0 (offset: 0x1520c) -> 0x4410 fde=[  24c4]
│ │ │ -  0xfffffffffffd50c4 (offset: 0x15110) -> 0x43dc fde=[  2490]
│ │ │ -  0xfffffffffffd5130 (offset: 0x1517c) -> 0x43f4 fde=[  24a8]
│ │ │ -  0xfffffffffffd5190 (offset: 0x151dc) -> 0x4410 fde=[  24c4]
│ │ │    0xfffffffffffd5220 (offset: 0x1526c) -> 0x442c fde=[  24e0]
│ │ │    0xfffffffffffd531c (offset: 0x15368) -> 0x4480 fde=[  2534]
│ │ │    0xfffffffffffd5374 (offset: 0x153c0) -> 0x449c fde=[  2550]
│ │ │    0xfffffffffffd53c0 (offset: 0x1540c) -> 0x44bc fde=[  2570]
│ │ │    0xfffffffffffd5408 (offset: 0x15454) -> 0x44dc fde=[  2590]
│ │ │    0xfffffffffffd54ac (offset: 0x154f8) -> 0x44fc fde=[  25b0]
│ │ │    0xfffffffffffd54bc (offset: 0x15508) -> 0x4510 fde=[  25c4]
│ │ │ @@ -4821,43 +4821,43 @@
│ │ │    DW_CFA_offset: r30 (x30) at cfa-208
│ │ │    DW_CFA_offset: r19 (x19) at cfa-200
│ │ │    DW_CFA_offset: r22 (x22) at cfa-176
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │  
│ │ │ +00002478 0000000000000018 0000247c FDE cie=00000000 pc=0000000000015110..00000000000151a0
│ │ │ +  DW_CFA_advance_loc: 32 to 0000000000015130
│ │ │ -00002478 0000000000000014 0000247c FDE cie=00000000 pc=000000000000345c..0000000000003488
│ │ │ -  DW_CFA_advance_loc: 4 to 0000000000003460
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r30 (x30) at cfa-16
│ │ │ +  DW_CFA_advance_loc: 28 to 000000000001514c
│ │ │ +  DW_CFA_def_cfa_offset: 0
│ │ │ +  DW_CFA_restore: r30 (x30)
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │  
│ │ │ +00002494 0000000000000014 00002498 FDE cie=00000000 pc=000000000000345c..0000000000003488
│ │ │ +  DW_CFA_advance_loc: 4 to 0000000000003460
│ │ │ -00002490 0000000000000014 00002494 FDE cie=00000000 pc=0000000000015110..000000000001517c
│ │ │ -  DW_CFA_advance_loc: 104 to 0000000000015178
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r30 (x30) at cfa-16
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │  
│ │ │ +000024ac 0000000000000014 000024b0 FDE cie=00000000 pc=00000000000151a0..000000000001520c
│ │ │ +  DW_CFA_advance_loc: 104 to 0000000000015208
│ │ │ -000024a8 0000000000000018 000024ac FDE cie=00000000 pc=000000000001517c..00000000000151dc
│ │ │ -  DW_CFA_advance_loc: 52 to 00000000000151b0
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r30 (x30) at cfa-16
│ │ │ -  DW_CFA_advance_loc: 4 to 00000000000151b4
│ │ │ -  DW_CFA_def_cfa_offset: 0
│ │ │ -  DW_CFA_restore: r30 (x30)
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │  
│ │ │ +000024c4 0000000000000018 000024c8 FDE cie=00000000 pc=000000000001520c..000000000001526c
│ │ │ +  DW_CFA_advance_loc: 52 to 0000000000015240
│ │ │ -000024c4 0000000000000018 000024c8 FDE cie=00000000 pc=00000000000151dc..000000000001526c
│ │ │ -  DW_CFA_advance_loc: 32 to 00000000000151fc
│ │ │    DW_CFA_def_cfa_offset: 16
│ │ │    DW_CFA_offset: r30 (x30) at cfa-16
│ │ │ +  DW_CFA_advance_loc: 4 to 0000000000015244
│ │ │ -  DW_CFA_advance_loc: 28 to 0000000000015218
│ │ │    DW_CFA_def_cfa_offset: 0
│ │ │    DW_CFA_restore: r30 (x30)
│ │ │    DW_CFA_nop
│ │ │    DW_CFA_nop
│ │ │  
│ │ │  000024e0 0000000000000030 000024e4 FDE cie=00000000 pc=000000000001526c..0000000000015368
│ │ │    DW_CFA_advance_loc: 4 to 0000000000015270
│ │ ├── strings --all --bytes=8 {}
│ │ │┄ Ordering differences only
│ │ │ @@ -116,17 +116,17 @@
│ │ │  duk_api_string.c
│ │ │  result too long
│ │ │  not object coercible
│ │ │  [object 
│ │ │  [Symbol 
│ │ │  [buffer:%ld]
│ │ │  uncaught: %s
│ │ │ +invalid thread state (%ld)
│ │ │  invalid json (at offset %ld)
│ │ │  duk_bi_json.c
│ │ │ -invalid thread state (%ld)
│ │ │  invalid stack index %ld
│ │ │  %s required, found %s (stack index %ld)
│ │ │  heapobject
│ │ │  nativefunction
│ │ │  duk_hobject_misc.c
│ │ │  C stack depth limit
│ │ │  callstack limit
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -408,19 +408,19 @@
│ │ │  000000000000345c <duk__json_dec_syntax_error>:
│ │ │  duk__json_dec_syntax_error():
│ │ │  	str	x30, [sp, #-16]!
│ │ │  	mov	w2, #0xc8                  	// #200
│ │ │  	ldr	x1, [x0, #16]
│ │ │  	adrp	x3, 3e000 <duk_builtins_data+0xfc3>
│ │ │  	ldp	x0, x4, [x0]
│ │ │ +	add	x3, x3, #0x4e0
│ │ │ -	add	x3, x3, #0x4c5
│ │ │  	movk	w2, #0x500, lsl #16
│ │ │  	sub	x4, x4, x1
│ │ │  	adrp	x1, 3e000 <duk_builtins_data+0xfc3>
│ │ │ +	add	x1, x1, #0x4fd
│ │ │ -	add	x1, x1, #0x4e2
│ │ │  	bl	3394 <duk_err_handle_error_fmt>
│ │ │  
│ │ │  0000000000003488 <duk_err_require_type_index.constprop.0>:
│ │ │  duk_err_require_type_index.constprop.0():
│ │ │  	stp	x30, x19, [sp, #-48]!
│ │ │  	mov	w19, w2
│ │ │  	stp	x20, x21, [sp, #16]
│ │ │ @@ -13356,15 +13356,15 @@
│ │ │  	ldr	x1, [x1, #184]
│ │ │  	str	x1, [sp, #168]
│ │ │  	ldrb	w1, [x0, #73]
│ │ │  	str	w2, [sp, #164]
│ │ │  	str	w1, [sp, #184]
│ │ │  	bl	949c <duk_hthread_sync_and_null_currpc>
│ │ │  	mov	x0, x19
│ │ │ +	bl	15110 <duk__call_thread_state_update>
│ │ │ -	bl	151dc <duk__call_thread_state_update>
│ │ │  	ldr	x23, [x19, #64]
│ │ │  	ldp	w22, w0, [x23, #200]
│ │ │  	cmp	w22, w0
│ │ │  	b.lt	f468 <duk__handle_call_raw+0x78>  // b.tstop
│ │ │  	mov	x0, x19
│ │ │  	bl	16a78 <duk__call_c_recursion_limit_check_slowpath>
│ │ │  	add	w22, w22, #0x1
│ │ │ @@ -16863,15 +16863,15 @@
│ │ │  	ldr	x1, [x1, #136]
│ │ │  	add	x1, x1, #0x1
│ │ │  	str	x1, [x2, #136]
│ │ │  	bl	2b40 <_setjmp@plt>
│ │ │  	cbnz	w0, 12a84 <duk_handle_safe_call+0x19c>
│ │ │  	mov	w19, w0
│ │ │  	ldr	x0, [sp]
│ │ │ +	bl	15110 <duk__call_thread_state_update>
│ │ │ -	bl	151dc <duk__call_thread_state_update>
│ │ │  	ldr	x0, [sp]
│ │ │  	ldr	x21, [x0, #64]
│ │ │  	ldp	w20, w0, [x21, #200]
│ │ │  	cmp	w20, w0
│ │ │  	b.lt	129b8 <duk_handle_safe_call+0xd0>  // b.tstop
│ │ │  	ldr	x0, [sp]
│ │ │  	bl	16a78 <duk__call_c_recursion_limit_check_slowpath>
│ │ │ @@ -19528,101 +19528,101 @@
│ │ │  	mov	x0, x20
│ │ │  	strb	wzr, [sp, #135]
│ │ │  	bl	d140 <duk_fatal_raw>
│ │ │  	mov	x0, x2
│ │ │  	mov	w1, #0x1                   	// #1
│ │ │  	bl	2df0 <__longjmp_chk@plt>
│ │ │  
│ │ │ +0000000000015110 <duk__call_thread_state_update>:
│ │ │ +duk__call_thread_state_update():
│ │ │ +	ldr	x1, [x0, #64]
│ │ │ +	ldrb	w4, [x0, #73]
│ │ │ +	ldr	x2, [x1, #184]
│ │ │ +	cmp	x2, x0
│ │ │ +	b.ne	1514c <duk__call_thread_state_update+0x3c>  // b.any
│ │ │ +	cmp	w4, #0x2
│ │ │ +	b.eq	15180 <duk__call_thread_state_update+0x70>  // b.none
│ │ │ +	str	x30, [sp, #-16]!
│ │ │ +	mov	w2, #0x781                 	// #1921
│ │ │ +	adrp	x3, 3e000 <duk_builtins_data+0xfc3>
│ │ │ +	adrp	x1, 3e000 <duk_builtins_data+0xfc3>
│ │ │ +	add	x3, x3, #0x4c5
│ │ │ +	add	x1, x1, #0x24a
│ │ │ +	movk	w2, #0x600, lsl #16
│ │ │ +	bl	3394 <duk_err_handle_error_fmt>
│ │ │ +	cmp	w4, #0x1
│ │ │ +	b.ne	1512c <duk__call_thread_state_update+0x1c>  // b.any
│ │ │ +	str	x0, [x1, #184]
│ │ │ +	mov	w1, #0x2                   	// #2
│ │ │ +	strb	w1, [x0, #73]
│ │ │ +	mov	x0, #0x0                   	// #0
│ │ │ +	mov	x1, #0x0                   	// #0
│ │ │ +	mov	x2, #0x0                   	// #0
│ │ │ +	mov	x3, #0x0                   	// #0
│ │ │ +	mov	x4, #0x0                   	// #0
│ │ │ +	mov	x16, #0x0                   	// #0
│ │ │ +	mov	x17, #0x0                   	// #0
│ │ │ +	ret
│ │ │ +	mov	x0, #0x0                   	// #0
│ │ │ +	mov	x1, #0x0                   	// #0
│ │ │ +	mov	x2, #0x0                   	// #0
│ │ │ +	mov	x3, #0x0                   	// #0
│ │ │ +	mov	x4, #0x0                   	// #0
│ │ │ +	mov	x16, #0x0                   	// #0
│ │ │ +	mov	x17, #0x0                   	// #0
│ │ │ +	ret
│ │ │ +
│ │ │ +00000000000151a0 <duk__json_dec_decode_hex_escape>:
│ │ │ -0000000000015110 <duk__json_dec_decode_hex_escape>:
│ │ │  duk__json_dec_decode_hex_escape():
│ │ │  	adrp	x2, 3a000 <duk_log+0x80>
│ │ │  	add	x2, x2, #0xd30
│ │ │  	add	x2, x2, #0x14c
│ │ │  	mov	x4, #0x0                   	// #0
│ │ │  	mov	w5, #0x0                   	// #0
│ │ │  	ldr	x3, [x0, #8]
│ │ │  	add	x6, x3, #0x1
│ │ │  	str	x6, [x0, #8]
│ │ │  	ldrb	w3, [x3]
│ │ │  	ldrsb	x3, [x2, x3]
│ │ │ +	tbnz	w3, #31, 15204 <duk__json_dec_decode_hex_escape+0x64>
│ │ │ -	tbnz	w3, #31, 15174 <duk__json_dec_decode_hex_escape+0x64>
│ │ │  	add	w5, w5, #0x1
│ │ │  	add	x4, x3, x4, lsl #4
│ │ │  	cmp	w1, w5
│ │ │ +	b.ne	151b4 <duk__json_dec_decode_hex_escape+0x14>  // b.any
│ │ │ -	b.ne	15124 <duk__json_dec_decode_hex_escape+0x14>  // b.any
│ │ │  	mov	x0, x4
│ │ │  	mov	x1, #0x0                   	// #0
│ │ │  	mov	x2, #0x0                   	// #0
│ │ │  	mov	x3, #0x0                   	// #0
│ │ │  	mov	x4, #0x0                   	// #0
│ │ │  	mov	x5, #0x0                   	// #0
│ │ │  	mov	x6, #0x0                   	// #0
│ │ │  	mov	x16, #0x0                   	// #0
│ │ │  	mov	x17, #0x0                   	// #0
│ │ │  	ret
│ │ │  	str	x30, [sp, #-16]!
│ │ │  	bl	345c <duk__json_dec_syntax_error>
│ │ │  
│ │ │ +000000000001520c <duk__json_dec_req_stridx>:
│ │ │ -000000000001517c <duk__json_dec_req_stridx>:
│ │ │  duk__json_dec_req_stridx():
│ │ │  	ldr	x2, [x0]
│ │ │  	ldr	x2, [x2, #568]
│ │ │  	ldr	x1, [x2, w1, uxtw #3]
│ │ │  	add	x1, x1, #0x21
│ │ │  	ldrb	w2, [x1]
│ │ │ +	cbz	w2, 1524c <duk__json_dec_req_stridx+0x40>
│ │ │ -	cbz	w2, 151bc <duk__json_dec_req_stridx+0x40>
│ │ │  	ldr	x3, [x0, #8]
│ │ │  	add	x4, x3, #0x1
│ │ │  	str	x4, [x0, #8]
│ │ │  	ldrb	w3, [x3]
│ │ │  	cmp	w3, w2
│ │ │ +	b.eq	15244 <duk__json_dec_req_stridx+0x38>  // b.none
│ │ │ -	b.eq	151b4 <duk__json_dec_req_stridx+0x38>  // b.none
│ │ │  	str	x30, [sp, #-16]!
│ │ │  	bl	345c <duk__json_dec_syntax_error>
│ │ │  	add	x1, x1, #0x1
│ │ │ +	b	1521c <duk__json_dec_req_stridx+0x10>
│ │ │ -	b	1518c <duk__json_dec_req_stridx+0x10>
│ │ │ -	mov	x0, #0x0                   	// #0
│ │ │ -	mov	x1, #0x0                   	// #0
│ │ │ -	mov	x2, #0x0                   	// #0
│ │ │ -	mov	x3, #0x0                   	// #0
│ │ │ -	mov	x4, #0x0                   	// #0
│ │ │ -	mov	x16, #0x0                   	// #0
│ │ │ -	mov	x17, #0x0                   	// #0
│ │ │ -	ret
│ │ │ -
│ │ │ -00000000000151dc <duk__call_thread_state_update>:
│ │ │ -duk__call_thread_state_update():
│ │ │ -	ldr	x1, [x0, #64]
│ │ │ -	ldrb	w4, [x0, #73]
│ │ │ -	ldr	x2, [x1, #184]
│ │ │ -	cmp	x2, x0
│ │ │ -	b.ne	15218 <duk__call_thread_state_update+0x3c>  // b.any
│ │ │ -	cmp	w4, #0x2
│ │ │ -	b.eq	1524c <duk__call_thread_state_update+0x70>  // b.none
│ │ │ -	str	x30, [sp, #-16]!
│ │ │ -	mov	w2, #0x781                 	// #1921
│ │ │ -	adrp	x3, 3e000 <duk_builtins_data+0xfc3>
│ │ │ -	adrp	x1, 3e000 <duk_builtins_data+0xfc3>
│ │ │ -	add	x3, x3, #0x4f0
│ │ │ -	add	x1, x1, #0x24a
│ │ │ -	movk	w2, #0x600, lsl #16
│ │ │ -	bl	3394 <duk_err_handle_error_fmt>
│ │ │ -	cmp	w4, #0x1
│ │ │ -	b.ne	151f8 <duk__call_thread_state_update+0x1c>  // b.any
│ │ │ -	str	x0, [x1, #184]
│ │ │ -	mov	w1, #0x2                   	// #2
│ │ │ -	strb	w1, [x0, #73]
│ │ │ -	mov	x0, #0x0                   	// #0
│ │ │ -	mov	x1, #0x0                   	// #0
│ │ │ -	mov	x2, #0x0                   	// #0
│ │ │ -	mov	x3, #0x0                   	// #0
│ │ │ -	mov	x4, #0x0                   	// #0
│ │ │ -	mov	x16, #0x0                   	// #0
│ │ │ -	mov	x17, #0x0                   	// #0
│ │ │ -	ret
│ │ │  	mov	x0, #0x0                   	// #0
│ │ │  	mov	x1, #0x0                   	// #0
│ │ │  	mov	x2, #0x0                   	// #0
│ │ │  	mov	x3, #0x0                   	// #0
│ │ │  	mov	x4, #0x0                   	// #0
│ │ │  	mov	x16, #0x0                   	// #0
│ │ │  	mov	x17, #0x0                   	// #0
│ │ │ @@ -23542,15 +23542,15 @@
│ │ │  	ldr	x0, [sp, #24]
│ │ │  	cmp	w1, w2
│ │ │  	b.lt	18990 <duk__json_dec_objarr_entry+0x44>  // b.tstop
│ │ │  	mov	w2, #0x2cf                 	// #719
│ │ │  	adrp	x3, 3e000 <duk_builtins_data+0xfc3>
│ │ │  	adrp	x1, 3e000 <duk_builtins_data+0xfc3>
│ │ │  	add	x3, x3, #0x734
│ │ │ +	add	x1, x1, #0x4fd
│ │ │ -	add	x1, x1, #0x4e2
│ │ │  	movk	w2, #0x300, lsl #16
│ │ │  	bl	34d4 <duk_err_handle_error>
│ │ │  	add	w1, w1, #0x1
│ │ │  	str	w1, [x19, #52]
│ │ │  	ldp	x30, x19, [sp], #32
│ │ │  	mov	x0, #0x0                   	// #0
│ │ │  	mov	x1, #0x0                   	// #0
│ │ │ @@ -27852,15 +27852,15 @@
│ │ │  	b.ne	1c960 <duk__json_dec_string+0x140>  // b.any
│ │ │  	ldr	w0, [x19, #40]
│ │ │  	cbz	w0, 1c960 <duk__json_dec_string+0x140>
│ │ │  	mov	w1, #0x2                   	// #2
│ │ │  	b	1c9c0 <duk__json_dec_string+0x1a0>
│ │ │  	mov	w1, #0x4                   	// #4
│ │ │  	mov	x0, x19
│ │ │ +	bl	151a0 <duk__json_dec_decode_hex_escape>
│ │ │ -	bl	15110 <duk__json_dec_decode_hex_escape>

(etc)
```
### Notify maintainers

@fgaz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483698
