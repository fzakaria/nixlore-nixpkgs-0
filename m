From: "Parranoh" <Parranoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Evolution crashes when opening a PDF attachment on nixos-unstable
Date: Tue, 14 Oct 2025 15:20:01 +0000
Message-ID: <447162.c3402395057@nixpkgs.nixlore.dev>
In-Reply-To: <447162@nixpkgs.nixlore.dev>
References: <447162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447162#issuecomment-3402395057
X-GitHub-Login: Parranoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I get the same symptoms on 5da4a26309e796daa7ffca72df93dbe53b8164c7 (github:NixOS/nixpkgs/nixos-25.05) when I try to view the S/MIME signature on a mail. Steps to reproduce:
* send S/MIME-signed mail to self
* open this mail
* click the seal icon
* observe

Stack trace
```
                #0  0x00007f8e914efd50 g_str_hash (libglib-2.0.so.0 + 0x4fd50)
                #1  0x00007f8e914ee488 g_hash_table_lookup (libglib-2.0.so.0 + 0x4e488)
                #2  0x00007f8e89608872 e_web_view_element_clicked_cb (libevolution-util.so + 0x208872)
                #3  0x00007f8e91921ec8 g_closure_invoke (libgobject-2.0.so.0 + 0x17ec8)
                #4  0x00007f8e919368fb signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c8fb)
                #5  0x00007f8e91938369 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2e369)
                #6  0x00007f8e9193e022 g_signal_emit_valist (libgobject-2.0.so.0 + 0x34022)
                #7  0x00007f8e9193e0df g_signal_emit (libgobject-2.0.so.0 + 0x340df)
                #8  0x00007f8e8c898600 _ZN22ScriptMessageClientGtk14didPostMessageERN6WebKit12WebPageProxyEONS0_13FrameInfoDataERN3API12ContentWorldEONS0_26JavaScriptEvaluationResultE (libwebkit2gtk-4.1.so.0 + 0xe98600)
                #9  0x00007f8e8c93f5aa _ZN6WebKit29WebUserContentControllerProxy14didPostMessageEN3WTF23ObjectIdentifierGenericINS_26WebPageProxyIdentifierTypeENS1_38ObjectIdentifierMainThreadAccessTraitsImEEmEEONS_13FrameInfoDataENS2_INS_34ScriptMessageHandlerIdentifierTypeES5_mEEONS_26JavaScriptEvaluationResultEONS1_17CompletionHandlerIFvONSt12experimental15fundamentals_v38expectedISB_NS1_6StringEEEEEE (libwebkit2gtk-4.1.so.0 + 0xf3f5aa)
                #10 0x00007f8e8c271184 _ZN3IPC18handleMessageAsyncIN8Messages29WebUserContentControllerProxy14DidPostMessageENS_10ConnectionEN6WebKit29WebUserContentControllerProxyES6_FvN3WTF23ObjectIdentifierGenericINS5_26WebPageProxyIdentifierTypeENS7_38ObjectIdentifierMainThreadAccessTraitsImEEmEEONS5_13FrameInfoDataENS8_INS5_34ScriptMessageHandlerIdentifierTypeESB_mEEONS5_26JavaScriptEvaluationResultEONS7_17CompletionHandlerIFvONSt12experimental15fundamentals_v38expectedISH_NS7_6StringEEEEEEEEEvRT0_RNS_7DecoderEPT1_MT2_T3_ (libwebkit2gtk-4.1.so.0 + 0x871184)
                #11 0x00007f8e8c270f7a _ZN6WebKit29WebUserContentControllerProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0x870f7a)
                #12 0x00007f8e8c6e2a36 _ZN3IPC18MessageReceiverMap15dispatchMessageERNS_10ConnectionERNS_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xce2a36)
                #13 0x00007f8e8c81e349 _ZN6WebKit15WebProcessProxy15dispatchMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xe1e349)
                #14 0x00007f8e8c25a00e _ZN6WebKit15WebProcessProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0x85a00e)
                #15 0x00007f8e8c6db220 _ZN3IPC10Connection15dispatchMessageERNS_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xcdb220)
                #16 0x00007f8e8c6db4cb _ZN3IPC10Connection15dispatchMessageEN3WTF9UniqueRefINS_7DecoderEEE (libwebkit2gtk-4.1.so.0 + 0xcdb4cb)
                #17 0x00007f8e8c6db995 _ZN3IPC10Connection24dispatchIncomingMessagesEv (libwebkit2gtk-4.1.so.0 + 0xcdb995)
                #18 0x00007f8e8b199aca _ZN3WTF7RunLoop11performWorkEv (libjavascriptcoregtk-4.1.so.0 + 0x1999aca)
                #19 0x00007f8e8b25f7a6 _ZZN3WTF7RunLoopC1EvEN3$_08__invokeEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a5f7a6)
                #20 0x00007f8e8b25e96a _ZN3WTF7RunLoop3$_08__invokeEP8_GSourcePFiPvES4_ (libjavascriptcoregtk-4.1.so.0 + 0x1a5e96a)
                #21 0x00007f8e915018de g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x618de)
                #22 0x00007f8e91503b50 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b50)
                #23 0x00007f8e9150437c g_main_context_iteration (libglib-2.0.so.0 + 0x6437c)
                #24 0x00007f8e916f633d g_application_run (libgio-2.0.so.0 + 0xf633d)
                #25 0x00000000004048b5 main (/nix/store/wyyzm7x78axf0dp9d0rsw864ra436s7l-evolution-3.56.2/bin/.evolution-wrapped + 0x48b5)
                #26 0x00007f8e8902a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #27 0x00007f8e8902a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #28 0x00000000004049e5 _start (/nix/store/wyyzm7x78axf0dp9d0rsw864ra436s7l-evolution-3.56.2/bin/.evolution-wrapped + 0x49e5)
```
