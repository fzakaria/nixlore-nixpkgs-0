From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{crypton-x509-validation,tls}: Drop test disabling on powerpc64-linux, haskellPackages.crypton: Adjust comment about disabled tests
Date: Mon, 07 Dec 2026 15:02:30 +0000
Message-ID: <598526.c7486139072@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526#issuecomment-7486139072
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crypton` tests still fail on my machine.

  relevant bit of the log
```
  stream-cipher
    RC4
      1:                                     OK
      2:                                     OK
      3:                                     OK
    ChaCha
      8-128-K0-I0:                           FAIL
        tests/ChaCha.hs:121:
        expected: "\226\138_\164\166\DEL\140]\239\237>o\183\&04\134\170\132'\211\DC4\EM\167)W-wySI\DC1 \182J\184\231+\141\235\133\205j\234|\182\b\154\DLE\CAN$\190\235\b\129JB\138\171\US\162\200\SYN\b\ESC\138&\175D\138\ESC\169\ACK6\143\216\200\&81\193\140\236\140\237\129\SUB\STX\142g[\141+\232\252\224\129\SYN\\\234\233\241\209\183\169uIwIH\ENQi\206\184=\230\160\165\135\212\152O\EM\146_]3\142C\r"
         but got: "\226\138_\164\166\DEL\140]\239\237>o\183\&04\134\170\132'\211\DC4\EM\167)W-wySI\DC1 \182J\184\231+\141\235\133\205j\234|\182\b\154\DLE\CAN$\190\235\b\129JB\138\171\US\162\200\SYN\b\ESCS\147\254\168\b\166+\EM\184E\204\239\&2.\208\ra\247\133\168LD\213\NAK\164z\216\197\EM\155\184$o\195*%\146V\156\145\185@\224m\DEL\165\164j\165\190\136\185\189$d\231<\201\240B\251\SUB\184'"
        Use -p '/8-128-K0-I0/' to rerun this test only.
      12-128-K0-I0:                          FAIL
        tests/ChaCha.hs:121:
        expected: "\225\EOT{\169Gk\248\255\&1,\SOH\180\&4Z}\140\165y+\n\212g1?\GS\196\DC2\181\253\206\&2A\r\234\139h\189wL6\169 \240\146\160M?\149'O\190\255\151\188\132\145\252\239\&7\248Yp\180P\GSC\182\SUB\143~\EM\252\237\222\243h\174k\251\DC1\DLE\ESC\217\253>M\DC2}\227\r\178\219\ESCG.vBh\ETX\164^\NAK\185bu\EM\134\239\GS\157P\245\152\165\220\220\159\165)\162\131W\153\RSxN\162\SI"
         but got: "\225\EOT{\169Gk\248\255\&1,\SOH\180\&4Z}\140\165y+\n\212g1?\GS\196\DC2\181\253\206\&2A\r\234\139h\189wL6\169 \240\146\160M?\149'O\190\255\151\188\132\145\252\239\&7\248Yp\180Pe\149\167\159(\DC1r,\149\NUL\252\SINb\131\243\140R:<iOOE\192\146\242\219T\151\164\150NL\210gTm\203O/\229Z1#\227>2\CAN\200\&4\162\SIY\139\t\211\SYN\SOH\DC2W\255&\222"
        Use -p '/12-128-K0-I0/' to rerun this test only.
      20-128-K0-I0:                          FAIL (0.02s)
        tests/ChaCha.hs:121:
        expected: "\137g\tR`\131d\253\NUL\178\249\t6\240\&1\200\231V\225]\186\EOT\184I=\NULB\146Y\178\SIF\204\EOT\241\DC1$kl,\224f\190;\251\&2\217\170\SI\221\251\193!#\212\185\228O4\220\160Z\DLE?l\209\&5\194\135\140\131+X\150\177\&4\246\DC4*\157M\141\r\143\DLE&\210\n\n\129Q,\188\230\233u\138qC\208!\151\128\"\163\132\DC4\SUB\128\206\163\ACK/A\246zu.f\173\&4\DC1\152Lx~0\173"
         but got: "\137g\tR`\131d\253\NUL\178\249\t6\240\&1\200\231V\225]\186\EOT\184I=\NULB\146Y\178\SIF\204\EOT\241\DC1$kl,\224f\190;\251\&2\217\170\SI\221\251\193!#\212\185\228O4\220\160Z\DLE?\228\GS\234!\206 Y\251\209\148\&2\205w\150ohDQ\SUBw7Tp\236c\237\&4v\239\161\247\190\189\192\169@a\DEL\GS\246\&9\178AE\149\161\177l\DC2\255\139\193vLF\ESC\173\184\165>\t\179\183q"
        Use -p '/20-128-K0-I0/' to rerun this test only.
      8-256-K0-I0:                           FAIL (0.02s)
        tests/ChaCha.hs:121:
        expected: ">\NUL\239/\137_@\214\DEL[\184\232\US\t\165\161,\132\SO\195\206\154\DEL;\CAN\ESC\225\136\239q\SUB\RS\152L\225r\185!oA\159DSgEmV\EM1JB\163\218\134\176\SOH8{\253\184\SO\f\254B\210\174\250\r\234\165\193Q\191\n\219l\SOH\242\165\173\192\253X\DC2Y\249\162\170\220\242\SI\143\213f\162kP2\236\&8\187\197\218\152\238\foV\139\135*e\160\138\191%\GS\235!\187KV\229\216\130\RSh\170"
         but got: ">\NUL\239/\137_@\214\DEL[\184\232\US\t\165\161,\132\SO\195\206\154\DEL;\CAN\ESC\225\136\239q\SUB\RS\152L\225r\185!oA\159DSgEmV\EM1JB\163\218\134\176\SOH8{\253\184\SO\f\254B\153\f\SOH\208\165\vx\ESC\243\244\SOH]\188\ESC\246\vG\v![\196;\247bUw\134\230\154\142\128\FSQ\168\155\228\184\249\225{E$\207#\223\202\200\246f-\ETBc\166\t\234\242\203\RS]\148\RS\161\175\233"
        Use -p '/8-256-K0-I0/' to rerun this test only.
      12-256-K0-I0:                          FAIL (0.02s)
        tests/ChaCha.hs:121:
        expected: "\155\244\154j\aU\249S\129\US\206\DC2_&\131\213\EOT)\195\187I\224t\DC4~\NUL\137\165.\174\NAK_\ENQd\248y\210z\227\192,\232(4\172\250\140y:b\159,\160\222i\EMa\v\232/A\DC3&\190\v\213\136A >t\254\134\252q3\140\224\ETB=\198(\235\183\EM\189\203\204\NAK\NAK\133!L\192\137\180B%\141\205\161L\241\DC1\198\STX\184\151\ESC\140\200C\233\RSF\202\144QQ\192'D\166\176\ETB\230\147\SYN"
         but got: "\155\244\154j\aU\249S\129\US\206\DC2_&\131\213\EOT)\195\187I\224t\DC4~\NUL\137\165.\174\NAK_\ENQd\248y\210z\227\192,\232(4\172\250\140y:b\159,\160\222i\EMa\v\232/A\DC3&\190\DC1X\180\SOH#\213\242\228\&9\204\136\132n\231\193\231\179\195\220\136\f\225\170d\198\220\152\EM[\252\251r\244f\174\252\"+8\\\140\204\CAN\224TW\226\170k^\213[\220\DEL|\239\234\a*~r\NUL\236l"
        Use -p '/12-256-K0-I0/' to rerun this test only.
      20-256-K0-I0:                          FAIL (0.02s)
        tests/ChaCha.hs:121:
        expected: "v\184\224\173\160\241=\144@]j\229S\134\189(\189\210\EM\184\160\141\237\SUB\168\&6\239\204\139w\r\199\218AY|QWH\141w$\224?\184\216J7jC\184\244\NAK\CAN\161\FS\195\135\182i\178\238e\134\159\a\231\190UQ8z\152\186\151|s-\b\r\203\SI)\160H\227ei\DC2\198S>2\238z\237)\183!v\156\230NC\213q3\176t\216\&9\213\&1\237\US(Q\n\251E\172\225\n\USKyMo"
         but got: "v\184\224\173\160\241=\144@]j\229S\134\189(\189\210\EM\184\160\141\237\SUB\168\&6\239\204\139w\r\199\218AY|QWH\141w$\224?\184\216J7jC\184\244\NAK\CAN\161\FS\195\135\182i\178\238e\134D\170\148cyJ\143\128TM\227\254\196?\171+\151\137\161c\NAKw\FS(\be\159\253\a\144\140\198\159X\182\RSj\245\160\DC1Jd\bO@\153\169C\139\190O\206>\163.brM\198\130K\169\218L"
        Use -p '/20-256-K0-I0/' to rerun this test only.
      XChaCha20 example KAT:                 FAIL (0.03s)
        tests/ChaCha.hs:30:
        expected: "EY\171\186NH\193a\STX\232\187,\ENQ\230\148\DELP\167\134\222\SYN/\155\v~Y*\155S\208\212\233\141\141d\DLE\213@\161\166\&7[&\216\r\172\228\250\181#\132\199\&1\172\191\SYN\165\146<\fH\211W]M\r,g;fo\170s\DLEa'w\SOH\t:k\247\161X\168\134B\146\164\FSH\227\169\180\192\218\236\224\248\217\141\r~\ENQ\179z0{\187f31d\236\158\ESC$\234\rl?\253\220\236Oh\231D0V\EM:\ETX\200\DLE\225\DC3D\202\ACK\216\237\138+\251\RS\141H\207\166\188\SO\180\226FKt\129B@|\159C\SUB\238v\153`\225[\168\185h\144Fn\242Eu\153\133#\133\198a\247R\206 \249\218\f\t\171k\EM\223t\231j\149\150tF\248\208\253A^{\238*\DC2\161\DC4\194\SO\181)*\231\163I\174Wx \213R\n\US?\182*\ETB\206j~h\250|y\DC1\GS\136`\146\v\192H\239C\254\132Hl\203\135\194_\n\224E\240\204\225\231\152\154\154\162 \162\139\221H'\231Q\162Jm\\b\215\144\166c\147\185\&1\DC1\193\165]\215B\SUB\DLE\CANIt\199\197"
         but got: "EY\171\186NH\193a\STX\232\187,\ENQ\230\148\DELP\167\134\222\SYN/\155\v~Y*\155S\208\212\233\141\141d\DLE\213@\161\166\&7[&\216\r\172\228\250\181#\132\199\&1\172\191\SYN\165\146<\fH\211W]\192\187o\197\199e=f\166\166\210\184\129\133\ENQ@s\239|\248\158<\RS\154\240H\173\146L\202.z}\195\249\SOd\\\DC1V\175\ENQf\193\DELz\236\205U\176\197\US\167\SO\241\243\EOT\130Z\136\135\239=}\167h\132DL\SOg^\r\252\149`\236o\238\183\220\178\196v\208\197\149\246\177\STX\DC2N\212\RS\EOT\STX.\STX\152\187\210\191\DC4\240\238\166yy;3\ETB!\SYN~p\137wG\215\176\DC2\185}\166\245\ACKXB\140\223\142\233*\246\128W|\212a\244#\231C\176\DC37y\179C\SUB\173:xA\DC2u>\166\232\182\219K\158'\180\130B\135\EM\239\187]\206\132\146\129\247w\199\r\168x\239l\150W\140L\DEL\144aX\249\211\SO\153C\254\&9\154\ENQ\175\138\169\252H\231\&6-mtz\147\241\240\198\185X\ETX\203\132\186\vM\DC2.\SYN\179\230\206\128\167v\DLEQ\183\&2:M\161"
        Use -p '/XChaCha20 example KAT/' to rerun this test only.
      RFC 8439 A2 #1 ChaCha20:               OK (0.03s)
      RFC 8439 A2 #2 ChaCha20:               FAIL (0.03s)
        tests/ChaCha.hs:57:
        expected: "\163\251\240}\243\250/\222O7l\162>\130spA`]\159OOW\189\140\255,\GSKyU\236*\151\148\139\211r)\NAK\200\243\211\&7\247\211p\ENQ\SO\158\150\214G\183\195\159V\224\&1\202^\182%\r@B\224'\133\236\236\250KK\181\232\234\208D\SO \182\232\219\t\216\129\167\198\DC3/B\SORyPB\189\250ws\216\169\ENQ\DC4G\179)\FS\225A\FSh\EOTeU*\166\196\ENQ\183vM^\135\190\168Z\208\SI\132I\237\143r\208\214b\171\ENQ&\145\202fBK\200m-\248\SO\164\USC\171\249\&7\211%\157\196\178\208\223\180\138l\145\&9\221\215\247if\233(\230\&5U;\167l\\\135\157{5\212\158\178\230+\bq\205\172c\137\&9\226^\138\RS\SO\249\213(\SI\168\202\&2\139\&5\FS<vY\137\203\207=\170\139l\204:\175\159\&9y\201+7 \252\136\220\149\237\132\161\190\ENQ\156d\153\185\253\162\&6\231\232\CAN\176K\v\195\156\RS\135k\EM;\254Uiu?\136\DC2\140\192\138\170\155c\209\161o\128\239%T\215\CAN\156A\USXi\202R\197\184?\163o\242\SYN\185\193\211\NULb\190\188\253-\197\188\224\145\EM4\253\167\154\134\246\230\152\206\215Y\195\255\155dw3\143=\164\249\205\133\DC4\234\153\130\204\175\179A\178\&8M\217\STX\243\209\171z\198\GS\210\156o!\186[\134/70\227|\253\196\253\128l\"\242!"
         but got: "X8\154\186\&5\181\130\SYN\191d\DC2\208\189\199\&4V\160\&1\168\146\209>\230\r\173+4v\132OYu\DEL\176\f\183T\DC1\238\218\205\204\129\196\205\207L\\e6\227\146\226Z\180\176E$\218E\177\204\CAN>\165BO5\n\GS\148S\233\216\RS\195\244\194p\229\154\184\STX\195\FS9H78\142,\SYN\244\ESC\137\192\218|`TW\244k\t\141\153\137S\232#\SOH\183\182\r\203N\FS\NUL\249~\167\a\136\133\221\247\SIOJl8S\215\218#\133\139\RS5\147\228u\140r\a\209\165\186\161\249\221\253\217\143L\211\&6\231\ETX\251\142\ACK\185\225\DC3H\184$\250(.\US\242X\170\190\ACK|:6\131\202\246\NAKy/\156q\192\187<<\187*\141\177u\238\210*w\156\207\184\157'\t\134\169\215(\161zq\ESCV \"\DC1\146;\ETX\223bp\174\230?uz\240\235\217\136j\253\144Q\144\216\165\202\198L\189?Mq\251\211\190\219\236\161\253\&5?\153\181U\153\243\158\189\137[,\225\208\214\131\208\196\222\213C\252uvz\181\216\DC1\202\245\230\&4x\151\245\240\241\&7\229\189\207\233N\ETB\202\220qV\181\RS\156\178\142\232'\232\165\164\141\SO~\229\US^H\139\EM\SYN*G\152\243\198\138\224\174\155\138\"\bRz{\244\241\184\157y\SI\148\146\221VR\SO\187\US\151\188\&1\223\":\253\231\143\139\162\195\199A\EOT\fz|U\136\169\DEL\NAK"
        Use -p '/RFC 8439 A2 #2 ChaCha20/' to rerun this test only.
      RFC 8439 A2 #3 ChaCha20:               FAIL (0.03s)
        tests/ChaCha.hs:74:
        expected: "b\230\&4\DEL\149\237\135\164_\250\231Bo'\161\223_\182\145\DLE\EOTL\rs\DC1\142\255\169[\SOH\229\207\SYNm=\242\215!\202\249\178\RS_\177Lahq\253\132\197O\157e\178\131\EMl\DEL\228\246\ENQS\235\243\156d\STX\196\"4\227*5k>vC\DC2\166\SUBU2\ENQW\SYN\234\214\150%h\248}??w\EOT\198\168\209\188\209\191MP\214\NAKKm\167\&1\177\135\181\141\253r\138\250\&6uzyz\193\136\209"
         but got: ",\148\192\CAN\154\240j.\176d\EOT\251\196a\150\&2w3\204\187\&5N\SO\145\169\SO\165>1\147\170BS\180\242\139\238\255\162#\173\CAN\251\222Uk\135\195\144\181e1\191\241=d&6`2\182\175\136\157.\229\230\168PHx\136:\137\DC4Hk\155\190.\SI\144\152'\175\172\173\237OE'\130I\150\160\220hZ\143\152\GSx\209\220\v\172\200K,k:f\183s\243\158\244P\154\250\208M\200\SUB\230y\138"
        Use -p '/RFC 8439 A2 #3 ChaCha20/' to rerun this test only.
      generate-combine:                      OK (0.12s)
        +++ OK, passed 100 tests.
      chunking-generate:                     OK (0.15s)
        +++ OK, passed 100 tests.
      chunking-combine:                      OK (0.39s)
        +++ OK, passed 100 tests.
    ChaChaPoly1305
      V1:                                    FAIL
        Exception: tag: expected "\SUB\225\vYO\t\226j~\144.\203\208`\ACK\145" but got: "\246vp\223\197\ACK2as\176gD=\213~j"
        ciphertext: expected "\211\SUB\141\&4d\142`\219{\134\175\188S\239~\194\164\173\237Q)n\b\254\169\226\181\167\&6\238b\214=\190\164^\140\169g\DC2\130\250\251i\218\146r\139\SUBq\222\n\158\ACK\v)\ENQ\214\165\182~\205;6\146\221\189\DEL-w\139\140\152\ETX\174\227(\t\ESCX\250\179$\228\250\214u\148U\133\128\139H1\215\188?\244\222\240\142Kz\157\229v\210e\134\206\198Ka\SYN" but got: "\171\SOH\215\162n\224\228\169\178\167\249\223\233c;0f\158\223f\222e\150^\252\247\240\143_\142\144\171\128\254\228\233\232}\136g\151%b\173\DC1BZs)\NUL\149\219\222d\238\154\173*V1\231\ETX'\SO!\DELG^e\235\DLE \ACK\251Q[\194\228CphNdM\SYN@\STX\163\242\138\251\136\166\181\169V8\246\192\226;w\be\160\236O\EM\189A=\207\"m"
        CallStack (from HasCallStack):
          error, called at tests/Utils.hs:154:19 in crypton-1.0.6-KXICWhZiaR0L40nWw40i9M-test-crypton:Utils
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-51OH0vul59RGy5CdYkIIfh:Control.Concurrent.Async
        
        
        Use -p '$0=="crypton.stream-cipher.ChaChaPoly1305.V1"' to rerun this test only.
      V1-decrypt:                            FAIL
        Exception: plaintext: expected "Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it." but got: "4z>\255o\GS\164\DC3\167Ev$\223\226\&1\158\167^WY\215d\248\128!} \b\n\f\147\SO\206`/\209D\243\214L/\255\208\162\235\153\b\155\\\EOT'\181`\r\131\213\205\142\211\254\246\187<W\221\206\131\SOH'\242\254\140\234\145\143\152\140\130*\b\230\149%\137\138\227\ETXB\213jW#\157\241\DLE\153dp{w\219\FS\ENQ\151\&0\246\249\\Y\234\219\237\&7U"
        CallStack (from HasCallStack):
          error, called at tests/Utils.hs:154:19 in crypton-1.0.6-KXICWhZiaR0L40nWw40i9M-test-crypton:Utils
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-51OH0vul59RGy5CdYkIIfh:Control.Concurrent.Async
        
        
        Use -p '/V1-decrypt/' to rerun this test only.
      V1-extended:                           FAIL
        Exception: tag: expected "\192\135Y$\193\199\152yG\222\175\216x\n\207I" but got: "zM*\148(2+\254\213N\NUL\SYN\166e\215\241"
        ciphertext: expected "\189m\ETB\157>\131\212;\149vW\148\147\192\233\&9W*\ETB\NUL%+\250\204\190\210\144,!9l\187s\FS\DEL\ESC\vJ\166D\v\243\168/N\218~9\174d\198p\140T\194\SYN\203\150\183.\DC2\DC3\180R/\140\155\164\r\181\217E\177\ESCi\185\130\193\187\158??\172+\195iH\143v\178\&85e\211\255\249!\249fL\151c}\169v\136\DC2\246\NAK\198\139\DC3\181." but got: "\171$\ACK@\196\168\143\SI\176\205\195\152]\242\233\ts\177\241\161\ETXT\ESCx6q\161\144\243P\185D\232^\DEL\220_+\EOT\238o\213\158\220`\194\v\DC2A\230\147.\178t\SOP\246\191\EM\a\137\&1@+K\147\a\a\191?T\228\204;Ry>\171\132\ETB~p\DC1[\241\200z#\219ys)\190\152S\245q\SUB\245Z\139\174\NAKF\219i\139^\142\SOi\204\197\234"
        CallStack (from HasCallStack):
          error, called at tests/Utils.hs:154:19 in crypton-1.0.6-KXICWhZiaR0L40nWw40i9M-test-crypton:Utils
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-51OH0vul59RGy5CdYkIIfh:Control.Concurrent.Async
        
        
        Use -p '$0=="crypton.stream-cipher.ChaChaPoly1305.V1-extended"' to rerun this test only.
      V1-extended-decrypt:                   FAIL
        Exception: plaintext: expected "Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it." but got: "Z(u\180\159X{UK\223\180K\171\\t\\A\246\131\207\ACK\DLE\135\148\252\203T\156\177\ENQ\180\140\232bo\161tF\155\147^\ACK\DEL\149\SOQUH\128\247\&9:\RSO\170 X[\142P\244W\212\SYN\ns\229\131\221\228\232\129\tIK\224\218\ENQM\169\&5'\216PT\212F\217\223\174g<\168>\194\DEL3\145\246sr\237\US\128\216\141\253\136\249\173\194\182\EOT\234"
        CallStack (from HasCallStack):
          error, called at tests/Utils.hs:154:19 in crypton-1.0.6-KXICWhZiaR0L40nWw40i9M-test-crypton:Utils
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-51OH0vul59RGy5CdYkIIfh:Control.Concurrent.Async
        
        
        Use -p '/V1-extended-decrypt/' to rerun this test only.
      nonce increment:                       OK (0.03s)
      RFC8439 A5 enc:                        FAIL (0.03s)
        tests/ChaChaPoly1305.hs:80:
        expected: "d\160\134\NAKu\134\SUB\244`\240b\199\155\230C\189^\128\\\253\&4\\\243\137\241\bg\n\199l\140\178Ll\252\CANu]C\238\160\158\233N8-&\176\189\183\183<2\ESC\SOH\NUL\212\240;\DEL5X\148\207\&3/\131\SOq\v\151\206\152\200\168J\189\v\148\129\DC4\173\ETBn\NUL\141\&3\189`\249\130\177\255\&7\200U\151\151\160n\244\240\239a\193\134\&2N+5\ACK86\ACK\144{j|\STX\176\249\246\NAK{S\200g\228\185\SYNlv{\128MF\165\155R\SYN\205\231\164\233\144@\197\164\EOT3\"^\226\130\161\176\160lR>\175E4\215\248?\161\NAK[\NULGq\140\188Tj\r\a+\EOT\179VN\234\ESCB\"s\245H'\SUB\v\178\&1`S\250v\153\EMU\235\214\&1YCN\206\187NFm\174Z\DLEs\166rv'\tz\DLEI\230\ETB\217\GS6\DLE\148\250h\240\255w\152q00[\234\186.\218\EOT\223\153{qMlo,)\166\173\\\180\STX+\STXp\155"
         but got: "r2R\164\191\246d\179p\229\130\129]$[\203\178\223V]%\177\154L&\247\130\EOT,>\186\184\131\244l\163\167\129\163\189=<\240}wK{)=\216T\US5\145\156\SI7\178\163\134\195\179\194\215\\\232\DC28o\246\243]5\140T\204\138\186\163\255\147\&0x\SO\173\SUB0\n\251\n\US\198\SYN\208\138y\182&r\FS\151\244r]n3V\159\158=\170\149\DC3\232\189\173\232\214\&3\160i\DEL\166>\242\227\183\180\143\177\143\232b&\174\&2\186\SOHQk\ENQS\148l\240b\179\203\DC4`\247\159\163?\169}-\221\160\179sj\199BM\226i+\220\134\DC1\NAK\193\152\173V\160\215\150\t\153>;O%\194\214\180\154S'L\172q9/\128\249%q\238M\183]\FS\203\231\138\139\249\&7\156\DC4\183\208\136=\177\198\172\145\137\168\149\CAN\165\200[\198\248\249\EOT=>o\\3\204Y\SO\a\SI\215\157\&5\164\243\DEL\a\143/\137\202\ACK#\177\162xw\185\238\&4Cg<"
        Use -p '/RFC8439 A5 enc/' to rerun this test only.
      RFC8439 A5 dec:                        FAIL
        tests/ChaChaPoly1305.hs:86:
        expected: Just "Internet-Drafts are draft documents valid for a maximum of six months and may be updated, replaced, or obsoleted by other documents at any time. It is inappropriate to use Internet-Drafts as reference material or to cite them other than as /\226\128\156work in progress./\226\128\157"
         but got: Just "_\252\160\212\184\RS\ESC3=Q\146'\160\182kV\141-o\128u\159\b\163\163\223\129a\136'[o\161\236\227\155\164\189\140:\249\130\DEL\\=F<\185\237\SO\155Jj\255\240/\140$\184\138\159\147vu\NUL\169\229^m\221\ENQ\253\201d\145\231N\145U\ESC\167\232\US\EOT\204\227f\211\183\211\239\DC2\153\139#OD\213\254R\fv\189S\205\198\v\189\208|\201\201\ENQ\140T\246\237\222Yu\226\169\215*\194^\189\&5X\211\144\190x\210\195\NAKq\227#\t\161\217U\171@k\STXOy \245\168/\220x\189\255\222\130\255\181N\135\240\149\169\167\RS\242\245\&3D\EOTJ\141Y\223\190\216y\a,\a\196X\244\135\231\SOh $\194\165m=\182m0\141\215u=\255H\224\205\165)b\SYN\168Ym\229\184-~\192\191\150\244\186\224<c\176\246\179\171\155\176\179>\254\205d5[\RS\CAN\182\189\187l\DC1\133\203\190\157\&0\228\214\ESC`\255v\176X~\194\&0\163\151:"
        Use -p '/RFC8439 A5 dec/' to rerun this test only.
```
…but the branch i'm testing from is still on version 1.0.6, and the 1.1.5 version we currently package is not up-to-date (at least a major version behind), so I hesitate to make a fuss about this upstream… I'll just adjust the comment for now, and give that one another try some other time.
