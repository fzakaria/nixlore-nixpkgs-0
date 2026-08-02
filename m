From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs-slim
Date: Sun, 02 Aug 2026 12:18:14 +0000
Message-ID: <548402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548402
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce
```sh
git clone --depth 1 --single-branch --revision 5b4f72e1705a63aace42900610c4db82cb4af0ec https://github.com/NixOS/nixpkgs
cd nixpkgs
nix build --rebuild .#nodejs-slim
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339394480

### Relevant log output
```js
not ok 3517 parallel/test-tls-over-http-tunnel
  ---
  duration_ms: 109.67900
  severity: fail
  exitcode: 1
  stack: |-
    CLIENT: Making CONNECT request
    PROXY: got a client connection
    PROXY: got CONNECT request
    PROXY: creating a tunnel
    PROXY: replying to client CONNECT request
    CLIENT: got CONNECT response
    CLIENT: Making HTTPS request
    SERVER: got request
    SERVER: sending response
    CLIENT: got HTTPS response
    node:events:487
          throw er; // Unhandled 'error' event
          ^
    
    Error: read ECONNRESET
        at TCP.onStreamRead (node:internal/stream_base_commons:216:20)
    Emitted 'error' event on Socket instance at:
        at emitErrorNT (node:internal/streams/destroy:170:8)
        at emitErrorCloseNT (node:internal/streams/destroy:129:3)
        at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
      errno: -104,
      code: 'ECONNRESET',
      syscall: 'read'
    }
    
    Node.js v24.18.0
  ...
```
```js
not ok 1860 parallel/test-http-agent-keepalive
  ---
  duration_ms: 415.60400
  severity: fail
  exitcode: 1
  stack: |-
    node:assert:152
      throw new AssertionError(obj);
      ^
    
    AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
    + actual - expected
    
    + [
    +   <ref *1> Socket {
    +     Symbol(async_id_symbol): -1,
    +     Symbol(kBuffer): null,
    +     Symbol(kBufferCb): null,
    +     Symbol(kBufferGen): null,
    +     Symbol(kBytesRead): 0,
    +     Symbol(kBytesWritten): 0,
    +     Symbol(kCapture): false,
    +     Symbol(kHandle): <ref *2> TCP {
    +       Symbol(owner_symbol): [Circular *1],
    +       Symbol(resource_symbol): ReusedHandle {
    +         handle: [Circular *2],
    +         type: 40
    +       },
    +       onconnection: null,
    +       reading: true
    +     },
    +     Symbol(kSetKeepAlive): true,
    +     Symbol(kSetKeepAliveInitialDelay): 1,
    +     Symbol(kSetNoDelay): true,
    +     Symbol(kSetTOS): undefined,
    +     Symbol(lastWriteQueueSize): 0,
    +     Symbol(shapeMode): true,
    +     Symbol(timeout): null,
    +     _closeAfterHandlingError: false,
    +     _events: {
    +       agentRemove: [Function: onRemove],
    +       close: [Function: onClose],
    +       connect: undefined,
    +       data: undefined,
    +       drain: undefined,
    +       end: [Function: onReadableStreamEnd],
    +       error: [Function: bound onceWrapper] {
    +         listener: [Function: freeSocketErrorListener]
    +       },
    +       finish: undefined,
    +       free: [Function: onFree],
    +       prefinish: undefined,
    +       readable: undefined,
    +       timeout: [Function: onTimeout]
    +     },
    +     _eventsCount: 6,
    +     _hadError: false,
    +     _host: 'localhost',
    +     _httpMessage: null,
    +     _maxListeners: undefined,
    +     _parent: null,
    +     _pendingData: null,
    +     _pendingEncoding: '',
    +     _readableState: ReadableState {
    +       Symbol(kState): 60303620,
    +       awaitDrainWriters: null,
    +       buffer: [],
    +       bufferIndex: 0,
    +       highWaterMark: 65536,
    +       length: 0,
    +       pipes: []
    +     },
    +     _server: null,
    +     _sockname: null,
    +     _writableState: WritableState {
    +       Symbol(kAfterWriteTickInfoValue): null,
    +       Symbol(kBufferedValue): null,
    +       Symbol(kState): 17563908,
    +       Symbol(kWriteCbValue): null,
    +       bufferedIndex: 0,
    +       corked: 0,
    +       highWaterMark: 65536,
    +       length: 0,
    +       onwrite: [Function (anonymous)],
    +       pendingcb: 0,
    +       writelen: 0
    +     },
    +     allowHalfOpen: false,
    +     connecting: false,
    +     parser: null,
    +     server: null,
    +     timeout: 0
    +   }
    + ]
    - undefined
    
        at Timeout.<anonymous> (/build/node-v24.18.0/test/parallel/test-http-agent-keepalive.js:100:18)
        at Timeout._onTimeout (/build/node-v24.18.0/test/common/index.js:479:15)
        at listOnTimeout (node:internal/timers:605:17)
        at process.processTimers (node:internal/timers:541:7) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: [
        <ref *1> Socket {
          connecting: false,
          _hadError: false,
          _parent: null,
          _host: 'localhost',
          _closeAfterHandlingError: false,
          _events: {
            close: [Function: onClose],
            error: [Function: bound onceWrapper] {
              listener: [Function: freeSocketErrorListener]
            },
            prefinish: undefined,
            finish: undefined,
            drain: undefined,
            data: undefined,
            end: [Function: onReadableStreamEnd],
            readable: undefined,
            connect: undefined,
            free: [Function: onFree],
            timeout: [Function: onTimeout],
            agentRemove: [Function: onRemove]
          },
          _readableState: ReadableState {
            highWaterMark: 65536,
            buffer: [],
            bufferIndex: 0,
            length: 0,
            pipes: [],
            awaitDrainWriters: null,
            Symbol(kState): 60303620
          },
          _writableState: WritableState {
            highWaterMark: 65536,
            length: 0,
            corked: 0,
            onwrite: [Function (anonymous)],
            writelen: 0,
            bufferedIndex: 0,
            pendingcb: 0,
            Symbol(kState): 17563908,
            Symbol(kBufferedValue): null,
            Symbol(kWriteCbValue): null,
            Symbol(kAfterWriteTickInfoValue): null
          },
          allowHalfOpen: false,
          _maxListeners: undefined,
          _eventsCount: 6,
          _sockname: null,
          _pendingData: null,
          _pendingEncoding: '',
          server: null,
          _server: null,
          _httpMessage: null,
          parser: null,
          timeout: 0,
          Symbol(async_id_symbol): -1,
          Symbol(kHandle): <ref *2> TCP {
            reading: true,
            onconnection: null,
            Symbol(owner_symbol): [Circular *1],
            Symbol(resource_symbol): ReusedHandle { type: 40, handle: [Circular *2] }
          },
          Symbol(lastWriteQueueSize): 0,
          Symbol(timeout): null,
          Symbol(kBuffer): null,
          Symbol(kBufferCb): null,
          Symbol(kBufferGen): null,
          Symbol(shapeMode): true,
          Symbol(kCapture): false,
          Symbol(kSetNoDelay): true,
          Symbol(kSetKeepAlive): true,
          Symbol(kSetKeepAliveInitialDelay): 1,
          Symbol(kSetTOS): undefined,
          Symbol(kBytesRead): 0,
          Symbol(kBytesWritten): 0
        }
      ],
      expected: undefined,
      operator: 'strictEqual',
      diff: 'simple'
    }
    
    Node.js v24.18.0
  ...
```
```js
not ok 4371 client-proxy/test-https-proxy-request-invalid-char-in-url
  ---
  duration_ms: 317.53300
  severity: fail
  exitcode: 1
  stack: |-
    [Upstream server] responding to request for '/carriage-return-in-host'
    [Proxy client] Received response from server for 'https://local\rhost:36693/carriage-return-in-host': Response for '/carriage-return-in-host'
    [Proxy client] #1 closed request for: 'https://local\rhost:36693/carriage-return-in-host'
    [Upstream server] responding to request for '/newline-in-host'
    [Upstream server] responding to request for '/crlf-in-host'
    [Proxy client] Received response from server for 'https://local\nhost:36693/newline-in-host': Response for '/newline-in-host'
    [Proxy client] #2 closed request for: 'https://local\nhost:36693/newline-in-host'
    [Proxy client] Received response from server for 'https://local\r\nhost:36693/crlf-in-host': Response for '/crlf-in-host'
    [Proxy client] #3 closed request for: 'https://local\r\nhost:36693/crlf-in-host'
    [Upstream server] responding to request for '/carriage-return-in-port'
    [Upstream server] responding to request for '/newline-in-port'
    [Proxy client] Received response from server for 'https://localhost:3\r6693/carriage-return-in-port': Response for '/carriage-return-in-port'
    [Proxy client] #4 closed request for: 'https://localhost:3\r6693/carriage-return-in-port'
    [Proxy client] Received response from server for 'https://localhost:3\n6693/newline-in-port': Response for '/newline-in-port'
    [Proxy client] #5 closed request for: 'https://localhost:3\n6693/newline-in-port'
    [Upstream server] responding to request for '/crlf-in-port'
    [Proxy client] Received response from server for 'https://localhost:3\r\n6693/crlf-in-port': Response for '/crlf-in-port'
    [Proxy client] #6 closed request for: 'https://localhost:3\r\n6693/crlf-in-port'
    All requests completed, shutting down.
    node:assert:152
      throw new AssertionError(obj);
      ^
    
    AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:
    + actual - expected
    
    + Set(16) {
    - Set(6) {
        {
    +     error: Error: read ECONNRESET
    +         at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'read'
    +     },
    +     source: 'proxy connect'
    +   },
    +   {
    +     error: Error: read ECONNRESET
    +         at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'read'
    +     },
    +     source: 'proxy connect'
    +   },
    +   {
    +     error: Error: read ECONNRESET
    +         at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'read'
    +     },
    +     source: 'proxy connect'
    +   },
    +   {
    +     error: Error: read ECONNRESET
    +         at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'read'
    +     },
    +     source: 'proxy connect'
    +   },
    +   {
    +     error: Error: read ECONNRESET
    +         at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'read'
    +     },
    +     source: 'proxy connect'
    +   },
    +   {
    +     error: Error: write ECONNRESET
    +         at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    +         at writeGeneric (node:internal/stream_base_commons:150:3)
    +         at Socket._writeGeneric (node:net:1026:11)
    +         at Socket._write (node:net:1038:8)
    +         at writeOrBuffer (node:internal/streams/writable:570:12)
    +         at _write (node:internal/streams/writable:499:10)
    +         at Writable.end (node:internal/streams/writable:821:17)
    +         at Socket.end (node:net:797:31)
    +         at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
    +         at Socket.emit (node:events:521:24) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'write'
    +     },
    +     source: 'client response for connect'
    +   },
    +   {
    +     error: Error: write ECONNRESET
    +         at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    +         at writeGeneric (node:internal/stream_base_commons:150:3)
    +         at Socket._writeGeneric (node:net:1026:11)
    +         at Socket._write (node:net:1038:8)
    +         at writeOrBuffer (node:internal/streams/writable:570:12)
    +         at _write (node:internal/streams/writable:499:10)
    +         at Writable.end (node:internal/streams/writable:821:17)
    +         at Socket.end (node:net:797:31)
    +         at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
    +         at Socket.emit (node:events:521:24) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'write'
    +     },
    +     source: 'client response for connect'
    +   },
    +   {
    +     error: Error: write ECONNRESET
    +         at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    +         at writeGeneric (node:internal/stream_base_commons:150:3)
    +         at Socket._writeGeneric (node:net:1026:11)
    +         at Socket._write (node:net:1038:8)
    +         at writeOrBuffer (node:internal/streams/writable:570:12)
    +         at _write (node:internal/streams/writable:499:10)
    +         at Writable.end (node:internal/streams/writable:821:17)
    +         at Socket.end (node:net:797:31)
    +         at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
    +         at Socket.emit (node:events:521:24) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'write'
    +     },
    +     source: 'client response for connect'
    +   },
    +   {
    +     error: Error: write ECONNRESET
    +         at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    +         at writeGeneric (node:internal/stream_base_commons:150:3)
    +         at Socket._writeGeneric (node:net:1026:11)
    +         at Socket._write (node:net:1038:8)
    +         at writeOrBuffer (node:internal/streams/writable:570:12)
    +         at _write (node:internal/streams/writable:499:10)
    +         at Writable.end (node:internal/streams/writable:821:17)
    +         at Socket.end (node:net:797:31)
    +         at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
    +         at Socket.emit (node:events:521:24) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'write'
    +     },
    +     source: 'client response for connect'
    +   },
    +   {
    +     error: Error: write ECONNRESET
    +         at afterWriteDispatched (node:internal/stream_base_commons:159:15)
    +         at writeGeneric (node:internal/stream_base_commons:150:3)
    +         at Socket._writeGeneric (node:net:1026:11)
    +         at Socket._write (node:net:1038:8)
    +         at writeOrBuffer (node:internal/streams/writable:570:12)
    +         at _write (node:internal/streams/writable:499:10)
    +         at Writable.end (node:internal/streams/writable:821:17)
    +         at Socket.end (node:net:797:31)
    +         at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
    +         at Socket.emit (node:events:521:24) {
    +       code: 'ECONNRESET',
    +       errno: -104,
    +       syscall: 'write'
    +     },
    +     source: 'client response for connect'
    +   },
    +   {
          headers: {
            host: 'localhost:36693'
          },
          method: 'CONNECT',
          url: 'localhost:36693'
    
        at Immediate.<anonymous> (file:///build/node-v24.18.0/test/client-proxy/test-https-proxy-request-invalid-char-in-url.mjs:97:18)
        at Immediate._onImmediate (/build/node-v24.18.0/test/common/index.js:479:15)
        at process.processImmediate (node:internal/timers:504:21) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: Set(16) {
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          error: Error: read ECONNRESET
              at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'read'
          },
          source: 'proxy connect'
        },
        {
          error: Error: write ECONNRESET
              at afterWriteDispatched (node:internal/stream_base_commons:159:15)
              at writeGeneric (node:internal/stream_base_commons:150:3)
              at Socket._writeGeneric (node:net:1026:11)
              at Socket._write (node:net:1038:8)
              at writeOrBuffer (node:internal/streams/writable:570:12)
              at _write (node:internal/streams/writable:499:10)
              at Writable.end (node:internal/streams/writable:821:17)
              at Socket.end (node:net:797:31)
              at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
              at Socket.emit (node:events:521:24) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'write'
          },
          source: 'client response for connect'
        },
        {
          error: Error: read ECONNRESET
              at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'read'
          },
          source: 'proxy connect'
        },
        {
          error: Error: write ECONNRESET
              at afterWriteDispatched (node:internal/stream_base_commons:159:15)
              at writeGeneric (node:internal/stream_base_commons:150:3)
              at Socket._writeGeneric (node:net:1026:11)
              at Socket._write (node:net:1038:8)
              at writeOrBuffer (node:internal/streams/writable:570:12)
              at _write (node:internal/streams/writable:499:10)
              at Writable.end (node:internal/streams/writable:821:17)
              at Socket.end (node:net:797:31)
              at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
              at Socket.emit (node:events:521:24) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'write'
          },
          source: 'client response for connect'
        },
        {
          error: Error: read ECONNRESET
              at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'read'
          },
          source: 'proxy connect'
        },
        {
          error: Error: write ECONNRESET
              at afterWriteDispatched (node:internal/stream_base_commons:159:15)
              at writeGeneric (node:internal/stream_base_commons:150:3)
              at Socket._writeGeneric (node:net:1026:11)
              at Socket._write (node:net:1038:8)
              at writeOrBuffer (node:internal/streams/writable:570:12)
              at _write (node:internal/streams/writable:499:10)
              at Writable.end (node:internal/streams/writable:821:17)
              at Socket.end (node:net:797:31)
              at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
              at Socket.emit (node:events:521:24) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'write'
          },
          source: 'client response for connect'
        },
        {
          error: Error: read ECONNRESET
              at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'read'
          },
          source: 'proxy connect'
        },
        {
          error: Error: write ECONNRESET
              at afterWriteDispatched (node:internal/stream_base_commons:159:15)
              at writeGeneric (node:internal/stream_base_commons:150:3)
              at Socket._writeGeneric (node:net:1026:11)
              at Socket._write (node:net:1038:8)
              at writeOrBuffer (node:internal/streams/writable:570:12)
              at _write (node:internal/streams/writable:499:10)
              at Writable.end (node:internal/streams/writable:821:17)
              at Socket.end (node:net:797:31)
              at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
              at Socket.emit (node:events:521:24) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'write'
          },
          source: 'client response for connect'
        },
        {
          error: Error: read ECONNRESET
              at TCP.onStreamRead (node:internal/stream_base_commons:216:20) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'read'
          },
          source: 'proxy connect'
        },
        {
          error: Error: write ECONNRESET
              at afterWriteDispatched (node:internal/stream_base_commons:159:15)
              at writeGeneric (node:internal/stream_base_commons:150:3)
              at Socket._writeGeneric (node:net:1026:11)
              at Socket._write (node:net:1038:8)
              at writeOrBuffer (node:internal/streams/writable:570:12)
              at _write (node:internal/streams/writable:499:10)
              at Writable.end (node:internal/streams/writable:821:17)
              at Socket.end (node:net:797:31)
              at Socket.<anonymous> (/build/node-v24.18.0/test/common/proxy-server.js:102:13)
              at Socket.emit (node:events:521:24) {
            errno: -104,
            code: 'ECONNRESET',
            syscall: 'write'
          },
          source: 'client response for connect'
        }
      },
      expected: Set(6) {
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        },
        {
          method: 'CONNECT',
          url: 'localhost:36693',
          headers: { host: 'localhost:36693' }
        }
      },
      operator: 'deepStrictEqual',
      diff: 'simple'
    }
    
    Node.js v24.18.0
  ...
```
### Additional context

It's not 100% chance to fails on all these tests, may only fail on one or two of them, or even all get passed when lucky.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260726.8623c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.8) 2.34.8`
 - nixpkgs: `/nix/store/l2gisvk6pd5i2zn3a5cmdh8dmaghxf4s-source`

### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548402
